Feature: Update Existing Product

  Background: 
    * url 'https://fakestoreapi.com/'

Scenario: Update an existing product

 Given path 'products', 1
  And request
  """
  {
    "title": "Updated iPhone 17",
    "price": 8000,
    "description": "Updated description",
    "category": "Phones",
    "image": "http://apple.com/updated.png"
  }
  """
  When method put
  Then status 200
  And match response.id == 1
  And match response.title == 'Updated iPhone 17'
  And match response.price == 8000