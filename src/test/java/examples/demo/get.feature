Feature: Get Products

  Background: 
    * url 'https://fakestoreapi.com/'

  Scenario: Get all products
    Given path 'products'
    When method get
    Then status 200
    And match response[1].price == 22.3
    And match response[2].title == 'Mens Cotton Jacket'

  Scenario: Get product by id
    Given path 'products', 1
    When method get
    Then status 200
    And match response.title == 'Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops'
    And match response.rating.rate == 3.9

Scenario Outline: Verify product ratings
   Given path 'products', <id>
    When method get
    Then status 200
    And match response.price == <price>

  Examples:
    | id | price |
    | 1  | 109.95  |
    | 2  | 22.3 |
    | 3  | 55.99 |

Scenario: Get posts from JSONPlaceholder API
  Given url 'https://jsonplaceholder.typicode.com'
  And path 'posts'
  When method get
  Then status 200
  And match response[0].userId == '#number'
  And match response[0].id == '#number'
  And match response[0].title == '#string'
  And match response[0].body == '#string'