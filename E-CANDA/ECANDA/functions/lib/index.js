const functions = require('firebase-functions');
const admin = require('firebase-admin');
const stripe = require('stripe')(functions.config().stripe.secret);

admin.initializeApp();

exports.onUserCreate = functions.firestore
  .document('users/{userId}')
  .onCreate(async (snap, context) => {
    const user = snap.data();
    
    if (user.role === 'vendor' || user.role === 'delivery') {
      await admin.firestore().collection('notifications').add({
        userId: context.params.userId,
        title: 'Compte en attente',
        body: 'Votre compte est en cours de validation par l\'administrateur.',
        type: 'account_pending',
        read: false,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    }
  });

exports.onOrderCreate = functions.firestore
  .document('orders/{orderId}')
  .onCreate(async (snap, context) => {
    const order = snap.data();
    
    // Notify vendor
    await admin.firestore().collection('notifications').add({
      userId: order.vendorId,
      title: 'Nouvelle commande',
      body: `Commande #${context.params.orderId} recue`,
      type: 'new_order',
      read: false,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
  });

exports.onOrderUpdate = functions.firestore
  .document('orders/{orderId}')
  .onUpdate(async (change, context) => {
    const before = change.before.data();
    const after = change.after.data();
    
    if (before.status !== after.status) {
      // Notify client
      await admin.firestore().collection('notifications').add({
        userId: after.clientId,
        title: 'Statut commande',
        body: `Votre commande est maintenant: ${after.status}`,
        type: 'order_status',
        read: false,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    }
  });

exports.createPaymentIntent = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'Unauthorized');
  }
  
  const { amount, currency = 'xaf' } = data;
  
  try {
    const paymentIntent = await stripe.paymentIntents.create({
      amount: Math.round(amount),
      currency,
      metadata: {
        userId: context.auth.uid,
      },
    });
    
    return { clientSecret: paymentIntent.client_secret };
  } catch (error) {
    throw new functions.https.HttpsError('internal', error.message);
  }
});

exports.processMoovMoneyPayment = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'Unauthorized');
  }
  
  const { phone, amount, orderId } = data;
  
  // Call Moov Money API (mock implementation)
  const response = {
    status: 'success',
    transactionId: `MOOV${Date.now()}`,
    message: 'Payment initiated',
  };
  
  return response;
});

exports.processAirtelMoneyPayment = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'Unauthorized');
  }
  
  const { phone, amount, orderId } = data;
  
  // Call Airtel Money API (mock implementation)
  const response = {
    status: 'success',
    transactionId: `AIRTEL${Date.now()}`,
    message: 'Payment initiated',
  };
  
  return response;
});

exports.calculateDeliveryFee = functions.https.onCall(async (data, context) => {
  const { shopLat, shopLng, deliveryLat, deliveryLng } = data;
  
  // Calculate distance using Haversine formula
  const R = 6371; // Earth's radius in km
  const dLat = (deliveryLat - shopLat) * Math.PI / 180;
  const dLng = (deliveryLng - shopLng) * Math.PI / 180;
  const a = Math.sin(dLat/2) * Math.sin(dLat/2) +
    Math.cos(shopLat * Math.PI / 180) * Math.cos(deliveryLat * Math.PI / 180) *
    Math.sin(dLng/2) * Math.sin(dLng/2);
  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a));
  const distance = R * c;
  
  // Calculate fee: 500 XAF base + 100 XAF per km
  const fee = Math.max(500, Math.round(500 + distance * 100));
  
  return { fee, distance: distance.toFixed(1) };
});

exports.getNearbyShops = functions.https.onCall(async (data, context) => {
  const { lat, lng, radius = 5000 } = data; // radius in meters
  
  const shops = await admin.firestore()
    .collection('shops')
    .where('status', '==', 'active')
    .where('isOpen', '==', true)
    .get();
  
  const nearbyShops = shops.docs
    .map(doc => ({ id: doc.id, ...doc.data() }))
    .filter(shop => {
      const shopLocation = admin.firestore().geoint(shop.latitude, shop.longitude);
      const userLocation = admin.firestore().geoint(lat, lng);
      return shopLocation.distance(userLocation) <= radius;
    });
  
  return nearbyShops;
});