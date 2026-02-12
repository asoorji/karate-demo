Feature: Add New Product

Background:
  * url 'https://fakestoreapi.com'

Scenario: Add a new product
  Given path 'products'
  And request
  """
  {
    "title": "iPhone 17",
    "price": 7000,
    "description": "New phone from Apple",
    "category": "Phones",
    "image": "http://apple.com"
  }
  """
  When method post
  Then status 201
  And match response.title == 'iPhone 17'
  And match response.price == 7000
  And match response.id != null

Scenario: Get Newly Added Product by ID
  Given path 'products', 1
  When method get
  Then status 200
  And match response ==
  """
  {
    id: '#number',
    title: '#string',
    price: '#number',
    description: '#string',
    category: '#string',
    image: '#regex ^https?://.*',
    rating: {
      rate: '#number',
      count: '#number'
    }
  }
  """