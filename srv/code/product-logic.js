/**
 * 
 * @On(event = { "CREATE" }, entity = "demoSrv.Product")
 * @param {cds.Request} request - User information, tenant-specific CDS model, headers and query parameters
 * @param {Function} next - Callback function to the next handler
*/
module.exports = async function(request, next) {
  const { Product } = cds.entities;

  // Extract productID from the request data
  const { productID } = request.data;

  // Check if productID is provided
  if (!productID) {
    return request.reject(400, 'Product ID is mandatory');
  }

  // Query the database to check for existing product with the same productID
  const existingProduct = await SELECT.one.from(Product).where({ productID });

  // If a product with the same productID exists, reject the request
  if (existingProduct) {
    return request.reject(409, `Product with ID '${productID}' already exists`);
  }

  // Proceed to the next handler if no duplicate is found
  return next();
}