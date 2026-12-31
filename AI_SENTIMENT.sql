-- Syntax: AI_SENTIMENT( <text> [, <categories_array>] [, <return_error_details>] )

------------------------------------------------------------
-- Scenario 1: Overall sentiment

SELECT AI_SENTIMENT('I love apple product, it works perfectly') AS CUSTOMER_OVERALL_SENTIMENT; 
SELECT AI_SENTIMENT('I love apple product, it works perfectly'):categories[0]:sentiment::STRING AS 
CUSTOMER_OVERALL_SENTIMENT; 

   -- 'I love apple product, it works perfectly and it is overpriced
--and battery backup is horrible!',
--['quality', 'price', 'battery']

------------------------------------------------------------
-- Scenario 2: Sentiment per aspect
------------------------------------------------------------
select AI_SENTIMENT('I love apple product, it works perfectly and it is overpriced
and battery backup is horrible!') AS CUSTOMER_OVERALL_SENTIMENT;

select AI_SENTIMENT('I love apple product, it works perfectly and it is overpriced
and battery backup is horrible!',['quality','price','battery']) AS CUSTMOMER_SENTIMENT_PER_ASPECT;


------------------------------------------------------------
-- Scenario 3: Data setup
------------------------------------------------------------
USE DATABASE cortex_ai_functionsdb;
USE SCHEMA cortex_ai_functionsdb.raw;

CREATE OR REPLACE TABLE support_tickets AS
SELECT
    column1 AS ticket_id,
    column2 AS ticket_text
FROM VALUES
    (1, 'I was charged twice for my subscription this month'),
    (2, 'The mobile app crashes every time I open the settings page'),
    (3, 'I forgot my password and the reset email never arrives'),
    (4, 'Please refund my last payment, I cancelled before renewal'),
    (5, 'Getting error 500 when uploading files larger than 10MB'),
    (6, 'How do I change the email address on my profile?'),
    (7, 'My invoice shows the wrong amount and the app freezes on checkout'),
    (8, 'Two-factor login code is not working on my new phone');

SELECT
    ticket_id,
    ticket_text,
    AI_SENTIMENT(ticket_text):categories[0]:sentiment::STRING AS overall_sentiment
FROM support_tickets;

------------------------------------------------------------
-- Scenario 4: Sentiment distribution
------------------------------------------------------------
SELECT
    AI_SENTIMENT(ticket_text):categories[0]:sentiment::STRING AS sentiment,
    COUNT(*) AS tickets
FROM support_tickets
GROUP BY 1;
