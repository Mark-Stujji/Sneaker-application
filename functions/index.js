const {onRequest} = require("firebase-functions/https");
const logger = require("firebase-functions/logger");
const axios = require("axios");
const admin = require("firebase-admin");

admin.initializeApp();

// ── Sandbox credentials ──
const CONSUMER_KEY = process.env.MPESA_CONSUMER_KEY;
const CONSUMER_SECRET = process.env.MPESA_CONSUMER_SECRET;
const SHORT_CODE = process.env.MPESA_SHORT_CODE;
const PASSKEY = process.env.MPESA_PASSKEY;

// ── Step 1: Get OAuth access token from Safaricom ──
async function getAccessToken() {
  const auth = Buffer.from(`${CONSUMER_KEY}:${CONSUMER_SECRET}`).toString("base64");

  const response = await axios.get(
    "https://sandbox.safaricom.co.ke/oauth/v1/generate?grant_type=client_credentials",
    { headers: { Authorization: `Basic ${auth}` } }
  );

  return response.data.access_token;
}

// ── Step 2: Trigger STK Push ──
exports.initiateStkPush = onRequest(async (req, res) => {
  try {
    const { phoneNumber, amount, orderId } = req.body;

    if (!phoneNumber || !amount || !orderId) {
      return res.status(400).json({ error: "Missing phoneNumber, amount, or orderId" });
    }

    const accessToken = await getAccessToken();

    const timestamp = new Date().toISOString().replace(/[^0-9]/g, "").slice(0, 14);
    const password = Buffer.from(SHORT_CODE + PASSKEY + timestamp).toString("base64");

    const stkResponse = await axios.post(
      "https://sandbox.safaricom.co.ke/mpesa/stkpush/v1/processrequest",
      {
        BusinessShortCode: SHORT_CODE,
        Password: password,
        Timestamp: timestamp,
        TransactionType: "CustomerPayBillOnline",
        Amount: amount,
        PartyA: phoneNumber,
        PartyB: SHORT_CODE,
        PhoneNumber: phoneNumber,
        CallBackURL: "https://YOUR_REGION-YOUR_PROJECT.cloudfunctions.net/mpesaCallback",
        AccountReference: orderId,
        TransactionDesc: "Fresh Kicks Outlet Order",
      },
      { headers: { Authorization: `Bearer ${accessToken}` } }
    );

    // Save the CheckoutRequestID so we can match the callback to this order
    await admin.firestore().collection("orders").doc(orderId).update({
      checkoutRequestId: stkResponse.data.CheckoutRequestID,
      status: "awaiting_payment",
    });

    res.status(200).json(stkResponse.data);
  } catch (error) {
    logger.error("STK Push error:", error.response?.data || error.message);
    res.status(500).json({ error: "STK Push failed" });
  }
});

// ── Step 3: Handle Safaricom's callback ──
exports.mpesaCallback = onRequest(async (req, res) => {
  logger.info("Callback received:", JSON.stringify(req.body));

  const callback = req.body.Body.stkCallback;
  const resultCode = callback.ResultCode;
  const checkoutRequestId = callback.CheckoutRequestID;

  const ordersRef = admin.firestore().collection("orders");
  const snapshot = await ordersRef.where("checkoutRequestId", "==", checkoutRequestId).get();

  if (!snapshot.empty) {
    const orderDoc = snapshot.docs[0];

    if (resultCode === 0) {
      const metadata = callback.CallbackMetadata.Item;
      const mpesaReceipt = metadata.find(i => i.Name === "MpesaReceiptNumber")?.Value;

      await orderDoc.ref.update({
        status: "paid",
        mpesaReceipt: mpesaReceipt || null,
      });
    } else {
      await orderDoc.ref.update({
        status: "payment_failed",
      });
    }
  }

  // Always respond 200, or Safaricom will keep retrying
  res.status(200).send("OK");
});