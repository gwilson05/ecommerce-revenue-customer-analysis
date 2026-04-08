{\rtf1\ansi\ansicpg1252\cocoartf2639
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\froman\fcharset0 Times-Bold;\f1\froman\fcharset0 Times-Roman;}
{\colortbl;\red255\green255\blue255;\red0\green0\blue0;}
{\*\expandedcolortbl;;\cssrgb\c0\c0\c0;}
{\*\listtable{\list\listtemplateid1\listhybrid{\listlevel\levelnfc23\levelnfcn23\leveljc0\leveljcn0\levelfollow0\levelstartat1\levelspace360\levelindent0{\*\levelmarker \{disc\}}{\leveltext\leveltemplateid1\'01\uc0\u8226 ;}{\levelnumbers;}\fi-360\li720\lin720 }{\listname ;}\listid1}
{\list\listtemplateid2\listhybrid{\listlevel\levelnfc23\levelnfcn23\leveljc0\leveljcn0\levelfollow0\levelstartat1\levelspace360\levelindent0{\*\levelmarker \{disc\}}{\leveltext\leveltemplateid101\'01\uc0\u8226 ;}{\levelnumbers;}\fi-360\li720\lin720 }{\listname ;}\listid2}}
{\*\listoverridetable{\listoverride\listid1\listoverridecount0\ls1}{\listoverride\listid2\listoverridecount0\ls2}}
\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\deftab720
\pard\pardeftab720\sa280\partightenfactor0

\f0\b\fs28 \cf0 \expnd0\expndtw0\kerning0
\outl0\strokewidth0 \strokec2 1. Total Revenue
\f1\b0\fs26 \strokec2 \
\pard\pardeftab720\partightenfactor0
\cf0 SELECT SUM(op.payment_value) AS total_revenue\
FROM olist_order_payments_dataset op\
JOIN olist_orders_dataset o\
  ON op.order_id = o.order_id\
WHERE o.order_status = 'delivered';\
\
\
\pard\tx220\tx720\pardeftab720\li720\fi-720\sa320\partightenfactor0
\ls1\ilvl0
\f0\b\fs29\fsmilli14667 \cf0 \strokec2 2. Revenue per Customer\
\pard\pardeftab720\li1920\fi-1920\sa320\partightenfactor0

\f1\b0 \cf0 SELECT
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0customer_unique_id,
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0SUM(order_revenue) AS customer_revenue
\fs24 \

\fs29\fsmilli14667 FROM (
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0SELECT
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0o.order_id,
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0c.customer_unique_id,
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0SUM(op.payment_value) AS order_revenue
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0FROM olist_orders_dataset o
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0JOIN olist_customers_dataset c
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0ON o.customer_id = c.customer_id
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0JOIN olist_order_payments_dataset op
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0ON o.order_id = op.order_id
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0GROUP BY o.order_id, c.customer_unique_id
\fs24 \

\fs29\fsmilli14667 ) t
\fs24 \

\fs29\fsmilli14667 GROUP BY customer_unique_id
\fs24 \
\pard\pardeftab720\li1920\fi-1920\partightenfactor0

\fs29\fsmilli14667 \cf0 ORDER BY customer_revenue DESC;\
\
\
\pard\tx220\tx720\pardeftab720\li720\fi-720\sa320\partightenfactor0
\ls2\ilvl0
\f0\b \cf0 \kerning1\expnd0\expndtw0 \outl0\strokewidth0 \
\ls2\ilvl0\expnd0\expndtw0\kerning0
\outl0\strokewidth0 \strokec2 3. Order cancellation rate\'a0
\f1\b0 \
\pard\pardeftab720\sa320\partightenfactor0
\cf0 SELECT
\fs24 \

\fs29\fsmilli14667 COUNT(CASE WHEN order_status = 'canceled' THEN 1 END) * 1.0
\fs24 \

\fs29\fsmilli14667 / COUNT(*) AS cancellation_rate
\fs24 \
\pard\pardeftab720\partightenfactor0

\fs29\fsmilli14667 \cf0 FROM olist_orders_dataset;
\fs24 \strokec2 \
\pard\pardeftab720\li1920\fi-1920\partightenfactor0
\cf0 \strokec2 \
\
\
\pard\pardeftab720\sa320\partightenfactor0

\f0\b\fs29\fsmilli14667 \cf0 \strokec2 4. Monthly Revenue Trends w/ seasons\'a0\'a0
\f1\b0 \strokec2 \
SELECT
\fs24 \
\pard\pardeftab720\sa320\partightenfactor0

\fs29\fsmilli14667 \cf0 \'a0\'a0\'a0\'a0season || ' ' || order_year AS season_year,
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0SUM(order_revenue) AS seasonal_revenue
\fs24 \

\fs29\fsmilli14667 FROM (
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0SELECT
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0o.order_id,
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0strftime('%Y', o.order_purchase_timestamp) AS order_year,
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0CASE
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0WHEN strftime('%m', o.order_purchase_timestamp) IN ('12','01','02') THEN 'Winter'
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0WHEN strftime('%m', o.order_purchase_timestamp) IN ('03','04','05') THEN 'Spring'
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0WHEN strftime('%m', o.order_purchase_timestamp) IN ('06','07','08') THEN 'Summer'
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0WHEN strftime('%m', o.order_purchase_timestamp) IN ('09','10','11') THEN 'Fall'
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0END AS season,
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0SUM(op.payment_value) AS order_revenue
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0FROM olist_orders_dataset o
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0JOIN olist_order_payments_dataset op
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0\'a0\'a0\'a0\'a0ON o.order_id = op.order_id
\fs24 \

\fs29\fsmilli14667 \'a0\'a0\'a0\'a0GROUP BY o.order_id
\fs24 \

\fs29\fsmilli14667 ) t
\fs24 \

\fs29\fsmilli14667 GROUP BY order_year, season
\fs24 \

\fs29\fsmilli14667 ORDER BY order_year, season;\
\
5. 
\f0\b \strokec2 Customer Segmentation
\f1\b0 \strokec2 \
SELECT\
    customer_unique_id,\
    total_orders,\
    customer_lifetime_value,\
    avg_order_value,\
    CASE\
        WHEN customer_lifetime_value > 5000 AND total_orders >= 3 THEN 'High Value'\
        WHEN customer_lifetime_value > 1500 OR total_orders >= 2 THEN 'Mid Value'\
        ELSE 'Low Value'\
    END AS customer_segment\
FROM (\
    SELECT\
        c.customer_unique_id,\
        COUNT(o.order_id) AS total_orders,\
        SUM(op.payment_value) AS customer_lifetime_value,\
        AVG(op.payment_value) AS avg_order_value\
    FROM olist_orders_dataset o\
    JOIN olist_customers_dataset c\
        ON o.customer_id = c.customer_id\
    JOIN olist_order_payments_dataset op\
        ON o.order_id = op.order_id\
    GROUP BY c.customer_unique_id\
) t\
ORDER BY customer_lifetime_value DESC;}