// Returning customers get 10% off.
// Amounts of 100 or more get an extra 5% off.
function calculateFinalPrice(amount, customer) {
  if (amount < 0) {
    throw new Error("The amount cannot be negative");
  }

  let discountRate = 0;
  if (customer.isReturning) {
    discountRate += 0.1;
  }
  if (amount >= 100) {
    discountRate += 0.05;
  }

  return Math.round(amount * (1 - discountRate) * 100) / 100;
}

module.exports = { calculateFinalPrice };
