COPY public.cart (cart_id, customer_id, product_id, quantity) FROM stdin;
1	1	1	1
2	2	2	1
3	3	3	2
4	4	4	1
5	5	5	1
6	6	6	1
7	7	7	2
8	8	8	1
9	9	9	2
10	10	10	1
11	11	3	3
12	12	5	1
13	13	7	2
14	14	9	1
15	15	10	2
\.
COPY public.category (category_id, name, description) FROM stdin;
1	Electronics	Gadgets and electronic items
2	Clothing	Men and Women clothing
3	Home Appliances	Appliances for home use
4	Books	Educational and fictional books
5	Footwear	Shoes, sandals, and sneakers
\.
COPY public.customer (customer_id, name, email, phone, address) FROM stdin;
1	Rahul Sharma	rahul.sharma@example.com	9876543210	Mumbai, Maharashtra
2	Priya Verma	priya.verma@example.com	8765432109	Delhi, India
3	Amit Singh	amit.singh@example.com	9988776655	Bangalore, Karnataka
4	Neha Agarwal	neha.agarwal@example.com	9090909090	Kolkata, West Bengal
6	Sanjay Rao	sanjay.rao@example.com	9345678123	Hyderabad, Telangana
7	Meera Iyer	meera.iyer@example.com	9456781234	Chennai, Tamil Nadu
8	Ankit Tiwari	ankit.tiwari@example.com	9567894321	Lucknow, Uttar Pradesh
9	Deepika Joshi	deepika.joshi@example.com	9654321876	Jaipur, Rajasthan
10	Ravi Malhotra	ravi.malhotra@example.com	9876123456	Pune, Maharashtra
11	Kiran Bhat	kiran.bhat@example.com	9087654321	Goa, India
12	Sneha Deshmukh	sneha.deshmukh@example.com	9765432198	Nagpur, Maharashtra
13	Arjun Mehta	arjun.mehta@example.com	9876512345	Surat, Gujarat
14	Divya Nair	divya.nair@example.com	9321456789	Kochi, Kerala
15	Harish Reddy	harish.reddy@example.com	9213456789	Visakhapatnam, Andhra Pradesh
16	Suresh Kumar	suresh.kumar@example.com	9876543211	Chennai, Tamil Nadu
5	Vikram Patel	vikram.patel@example.com	9123456780	Ahmedabad, Gujarat
22	Akash Gupta	akash.gupta@example.com	9898989898	Mumbai, Maharashtra
\.
COPY public.orders (order_id, customer_id, total_amount, status) FROM stdin;
1	1	79999.00	Completed
2	2	55999.00	Pending
3	3	799.00	Shipped
4	4	2499.00	Delivered
5	5	32999.00	Cancelled
6	6	5999.00	Processing
7	7	23999.00	Completed
8	8	699.00	Delivered
9	9	4999.00	Shipped
10	10	55999.00	Processing
11	11	32999.00	Pending
12	12	799.00	Completed
13	13	2499.00	Shipped
14	14	3799.00	Delivered
15	15	5999.00	Cancelled
\.

COPY public.payment (payment_id, order_id, payment_method, amount, status) FROM stdin;
1	1	UPI	79999.00	Successful
2	2	Credit Card	55999.00	Pending
3	3	Cash on Delivery	799.00	Processing
4	4	Debit Card	2499.00	Successful
5	5	Net Banking	32999.00	Failed
6	6	UPI	5999.00	Processing
7	7	Credit Card	23999.00	Successful
8	8	Debit Card	699.00	Successful
9	9	UPI	4999.00	Processing
10	10	Credit Card	55999.00	Successful
11	11	Net Banking	32999.00	Pending
12	12	Cash on Delivery	799.00	Delivered
13	13	UPI	2499.00	Processing
14	14	Debit Card	3799.00	Successful
15	15	Net Banking	5999.00	Failed
\.
COPY public.product (product_id, name, details, price, stock, category_id, rating) FROM stdin;
1	iPhone 15	Latest Apple smartphone	87998.90	10	1	\N
2	Samsung LED TV	55-inch 4K Smart TV	61598.90	5	1	\N
3	Men's T-Shirt	Cotton round-neck T-shirt	878.90	50	2	\N
4	Women's Saree	Silk saree with embroidery	2748.90	20	2	\N
5	Refrigerator	Double door fridge	36298.90	8	3	\N
6	Washing Machine	Fully automatic washing machine	26398.90	6	3	\N
7	Physics Textbook	Class 12 CBSE Physics	768.90	100	4	\N
8	Harry Potter Book Set	Complete 7-book series	6598.90	15	4	\N
9	Nike Running Shoes	High-performance running shoes	5498.90	30	5	\N
10	Adidas Sneakers	Casual sneakers for daily wear	4178.90	25	5	\N
\.