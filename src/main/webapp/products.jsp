
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>GlowCart | Products</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <style>
        body {
            background-color: #fff8fa;
        }

        .navbar {
            background-color: white;
        }

        .brand {
            color: #c65b83;
            font-size: 28px;
            font-weight: bold;
            text-decoration: none;
        }

        .btn-pink {
            background-color: #c65b83;
            color: white;
            border: none;
        }

        .btn-pink:hover {
            background-color: #a83d67;
            color: white;
        }

        .product-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 3px 12px #00000015;
            height: 100%;
        }

        .product-card img {
            width: 100%;
            height: 230px;
            object-fit: cover;
        }

        .product-info {
            padding: 18px;
        }

        .price {
            color: #c65b83;
            font-size: 20px;
            font-weight: bold;
        }

        .page-heading {
            background-color: #fce4ec;
            padding: 45px 15px;
            text-align: center;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar shadow-sm py-3">
    <div class="container">

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="brand">GlowCart.</a>

        <div class="d-flex gap-2 flex-wrap">

            <a href="${pageContext.request.contextPath}/index.jsp"
               class="btn btn-outline-dark">Home</a>

            <a href="${pageContext.request.contextPath}/cart.jsp"
               class="btn btn-outline-dark">Cart</a>

            <% if (session.getAttribute("customer") != null) { %>

                <a href="${pageContext.request.contextPath}/logout"
                   class="btn btn-danger">Logout</a>

            <% } else { %>

                <a href="${pageContext.request.contextPath}/Login.jsp"
                   class="btn btn-outline-dark">Login</a>

            <% } %>

        </div>
    </div>
</nav>


<!-- PAGE HEADING -->
<section class="page-heading">

    <h1>Our Beauty Collection</h1>

    <p>Discover products for your everyday beauty routine.</p>

</section>


<!-- PRODUCTS SECTION -->
<section class="container my-5">

    <div class="row g-4">


        <!-- PRODUCT 1 -->
        <div class="col-6 col-md-4 col-lg-3">
            <div class="product-card">

                <img src="https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=500"
                     alt="Face Cream">

                <div class="product-info">

                    <h5>Hydrating Face Cream</h5>

                    <p>Deep hydration for soft skin.</p>

                    <p class="price">₹399</p>

                    <form action="${pageContext.request.contextPath}/add-to-cart"
                          method="post">

                        <input type="hidden"
                               name="productName"
                               value="Hydrating Face Cream">

                        <input type="hidden"
                               name="price"
                               value="399">

                        <button type="submit" class="btn btn-pink w-100">
                            Add to Cart
                        </button>

                    </form>

                </div>
            </div>
        </div>


        <!-- PRODUCT 2 -->
        <div class="col-6 col-md-4 col-lg-3">
            <div class="product-card">

                <img src="https://images.unsplash.com/photo-1601049541289-9b1b7bbbfe19?w=500"
                     alt="Vitamin C Serum">

                <div class="product-info">

                    <h5>Vitamin C Serum</h5>

                    <p>For a fresh and glowing look.</p>

                    <p class="price">₹499</p>

                    <form action="${pageContext.request.contextPath}/add-to-cart"
                          method="post">

                        <input type="hidden"
                               name="productName"
                               value="Vitamin C Serum">

                        <input type="hidden"
                               name="price"
                               value="499">

                        <button type="submit" class="btn btn-pink w-100">
                            Add to Cart
                        </button>

                    </form>

                </div>
            </div>
        </div>


        <!-- PRODUCT 3 -->
        <div class="col-6 col-md-4 col-lg-3">
            <div class="product-card">

                <img src="https://images.unsplash.com/photo-1556229010-6c3f2c9ca5f8?w=500"
                     alt="Face Cleanser">

                <div class="product-info">

                    <h5>Gentle Face Cleanser</h5>

                    <p>Gentle daily face cleansing.</p>

                    <p class="price">₹299</p>

                    <form action="${pageContext.request.contextPath}/add-to-cart"
                          method="post">

                        <input type="hidden"
                               name="productName"
                               value="Gentle Face Cleanser">

                        <input type="hidden"
                               name="price"
                               value="299">

                        <button type="submit" class="btn btn-pink w-100">
                            Add to Cart
                        </button>

                    </form>

                </div>
            </div>
        </div>


        <!-- PRODUCT 4 -->
        <div class="col-6 col-md-4 col-lg-3">
            <div class="product-card">

                <img src="https://images.unsplash.com/photo-1556228720-195a672e8a03?w=500"
                     alt="Sunscreen">

                <div class="product-info">

                    <h5>Daily Sunscreen</h5>

                    <p>Everyday sun protection.</p>

                    <p class="price">₹349</p>

                    <form action="${pageContext.request.contextPath}/add-to-cart"
                          method="post">

                        <input type="hidden"
                               name="productName"
                               value="Daily Sunscreen">

                        <input type="hidden"
                               name="price"
                               value="349">

                        <button type="submit" class="btn btn-pink w-100">
                            Add to Cart
                        </button>

                    </form>

                </div>
            </div>
        </div>


        <!-- PRODUCT 5 -->
        <div class="col-6 col-md-4 col-lg-3">
            <div class="product-card">

                <img src="https://images.unsplash.com/photo-1571781926291-c477ebfd024b?w=500"
                     alt="Face Mask">

                <div class="product-info">

                    <h5>Refreshing Face Mask</h5>

                    <p>For a refreshing skincare routine.</p>

                    <p class="price">₹249</p>

                    <form action="${pageContext.request.contextPath}/add-to-cart"
                          method="post">

                        <input type="hidden"
                               name="productName"
                               value="Refreshing Face Mask">

                        <input type="hidden"
                               name="price"
                               value="249">

                        <button type="submit" class="btn btn-pink w-100">
                            Add to Cart
                        </button>

                    </form>

                </div>
            </div>
        </div>


        <!-- PRODUCT 6 -->
        <div class="col-6 col-md-4 col-lg-3">
            <div class="product-card">

                <img src="https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?w=500"
                     alt="Body Lotion">

                <div class="product-info">

                    <h5>Body Lotion</h5>

                    <p>Moisturizing everyday body lotion.</p>

                    <p class="price">₹299</p>

                    <form action="${pageContext.request.contextPath}/add-to-cart"
                          method="post">

                        <input type="hidden"
                               name="productName"
                               value="Body Lotion">

                        <input type="hidden"
                               name="price"
                               value="299">

                        <button type="submit" class="btn btn-pink w-100">
                            Add to Cart
                        </button>

                    </form>

                </div>
            </div>
        </div>


        <!-- PRODUCT 7 -->
        <div class="col-6 col-md-4 col-lg-3">
            <div class="product-card">

                <img src="https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=500"
                     alt="Makeup Products">

                <div class="product-info">

                    <h5>Beauty Makeup Kit</h5>

                    <p>Beauty essentials in one kit.</p>

                    <p class="price">₹599</p>

                    <form action="${pageContext.request.contextPath}/add-to-cart"
                          method="post">

                        <input type="hidden"
                               name="productName"
                               value="Beauty Makeup Kit">

                        <input type="hidden"
                               name="price"
                               value="599">

                        <button type="submit" class="btn btn-pink w-100">
                            Add to Cart
                        </button>

                    </form>

                </div>
            </div>
        </div>


        <!-- PRODUCT 8 -->
        <div class="col-6 col-md-4 col-lg-3">
            <div class="product-card">

                <img src="https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=500"
                     alt="Beauty Products">

                <div class="product-info">

                    <h5>Daily Beauty Essentials</h5>

                    <p>Simple essentials for daily care.</p>

                    <p class="price">₹449</p>

                    <form action="${pageContext.request.contextPath}/add-to-cart"
                          method="post">

                        <input type="hidden"
                               name="productName"
                               value="Daily Beauty Essentials">

                        <input type="hidden"
                               name="price"
                               value="449">

                        <button type="submit" class="btn btn-pink w-100">
                            Add to Cart
                        </button>

                    </form>

                </div>
            </div>
        </div>


    </div>

</section>


<!-- FOOTER -->
<footer class="text-center text-white py-4"
        style="background:#382832;">

    <h3>GlowCart.</h3>

    <p>Your Beauty, Our Passion.</p>

    <p>© 2026 GlowCart. All Rights Reserved.</p>

</footer>

</body>
</html>
