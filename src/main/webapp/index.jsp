
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>GlowCart - Beauty & Skincare Store</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .navbar {
            background-color: white;
            padding: 15px 0;
        }

        .brand {
            color: #c65b83;
            font-size: 28px;
            font-weight: bold;
            text-decoration: none;
        }

        .nav-buttons {
            display: flex;
            align-items: center;
            gap: 12px;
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

        .hero {
            padding: 60px 0;
            background-color: #fff5f8;
        }

        .hero-image {
            width: 100%;
            max-width: 450px;
            border-radius: 15px;
        }

        .hero h1 {
            color: #8e3158;
            font-size: 45px;
            font-weight: bold;
        }

        .section-heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .category-card {
            text-align: center;
            padding: 15px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 3px 12px #00000012;
            height: 100%;
        }

        .category-card img {
            width: 100%;
            height: 150px;
            object-fit: cover;
            border-radius: 10px;
        }

        .product-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 3px 12px #00000012;
            height: 100%;
        }

        .product-card img {
            width: 100%;
            height: 220px;
            object-fit: cover;
        }

        .product-info {
            padding: 15px;
        }

        .offer-section {
            background: #fce4ec;
            padding: 50px 15px;
            margin-top: 40px;
        }

        .footer {
            background: #382832;
            color: white;
            padding: 30px;
            margin-top: 50px;
        }

        @media (max-width: 768px) {
            .nav-buttons {
                flex-wrap: wrap;
                margin-top: 15px;
            }

            .hero h1 {
                font-size: 32px;
            }
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar shadow-sm">
    <div class="container">

        <div class="d-flex justify-content-between align-items-center flex-wrap w-100">

            <a class="brand" href="${pageContext.request.contextPath}/index.jsp">
                GlowCart.
            </a>

            <div class="nav-buttons">

                <a href="${pageContext.request.contextPath}/index.jsp"
                   class="btn btn-outline-dark">Home</a>

                <a href="${pageContext.request.contextPath}/products.jsp"
                   class="btn btn-outline-dark">Products</a>

                <a href="${pageContext.request.contextPath}/cart.jsp"
                   class="btn btn-outline-dark">Cart</a>

                <% if (session.getAttribute("customer") != null) { %>

                    <a href="${pageContext.request.contextPath}/my-orders"
                       class="btn btn-outline-dark">My Orders</a>

                    <span class="text-success">Welcome!</span>

                    <a href="${pageContext.request.contextPath}/logout"
                       class="btn btn-danger">Logout</a>

                <% } else { %>

                    <a href="${pageContext.request.contextPath}/Login.jsp"
                       class="btn btn-outline-dark">Login</a>

                    <a href="${pageContext.request.contextPath}/register.jsp"
                       class="btn btn-pink">Register</a>

                <% } %>

            </div>

        </div>
    </div>
</nav>


<!-- HERO SECTION -->
<section class="hero">
    <div class="container">
        <div class="row align-items-center">

            <div class="col-md-6">

                <p class="text-uppercase text-secondary">
                    Beauty Starts Here
                </p>

                <h1>
                    Glow Naturally.<br>
                    Shine Beautifully.
                </h1>

                <p class="lead mt-3">
                    Discover your perfect skincare routine
                    with our amazing beauty collection.
                </p>

                <a href="${pageContext.request.contextPath}/products.jsp"
                   class="btn btn-pink btn-lg mt-3">
                    Shop Now
                </a>

            </div>

            <div class="col-md-6 text-center mt-4 mt-md-0">

                <img
                    src="https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=700"
                    class="hero-image"
                    alt="Beauty skincare products">

            </div>

        </div>
    </div>
</section>


<!-- CATEGORIES -->
<section class="container my-5" id="categories">

    <div class="section-heading">
        <h2>Shop By Category</h2>
        <p>Find everything your skin needs</p>
    </div>

    <div class="row g-4">

        <div class="col-6 col-md-3">
            <div class="category-card">
                <img src="https://images.unsplash.com/photo-1556229010-6c3f2c9ca5f8?w=400"
                     alt="Face wash">
                <h5 class="mt-3">Face Wash</h5>
            </div>
        </div>

        <div class="col-6 col-md-3">
            <div class="category-card">
                <img src="https://images.unsplash.com/photo-1601049541289-9b1b7bbbfe19?w=400"
                     alt="Serum">
                <h5 class="mt-3">Serums</h5>
            </div>
        </div>

        <div class="col-6 col-md-3">
            <div class="category-card">
                <img src="https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=400"
                     alt="Moisturizer">
                <h5 class="mt-3">Moisturizers</h5>
            </div>
        </div>

        <div class="col-6 col-md-3">
            <div class="category-card">
                <img src="https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400"
                     alt="Sunscreen">
                <h5 class="mt-3">Sunscreen</h5>
            </div>
        </div>

    </div>
</section>


<!-- FEATURED PRODUCTS -->
<section class="container my-5">

    <div class="section-heading">
        <h2>Featured Products</h2>
        <p>Our best picks for your beauty routine</p>
    </div>

    <div class="row g-4">

        <div class="col-6 col-md-3">
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1608248543803-ba4f8c70ae0b?w=400"
                     alt="Face cream">
                <div class="product-info">
                    <h5>Hydrating Face Cream</h5>
                    <p class="text-danger fw-bold">₹399</p>
                    <button class="btn btn-pink w-100">Add to Cart</button>
                </div>
            </div>
        </div>

        <div class="col-6 col-md-3">
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1601049541289-9b1b7bbbfe19?w=400"
                     alt="Serum">
                <div class="product-info">
                    <h5>Vitamin C Serum</h5>
                    <p class="text-danger fw-bold">₹499</p>
                    <button class="btn btn-pink w-100">Add to Cart</button>
                </div>
            </div>
        </div>

        <div class="col-6 col-md-3">
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1556229010-6c3f2c9ca5f8?w=400"
                     alt="Cleanser">
                <div class="product-info">
                    <h5>Gentle Face Cleanser</h5>
                    <p class="text-danger fw-bold">₹299</p>
                    <button class="btn btn-pink w-100">Add to Cart</button>
                </div>
            </div>
        </div>

        <div class="col-6 col-md-3">
            <div class="product-card">
                <img src="https://images.unsplash.com/photo-1556228720-195a672e8a03?w=400"
                     alt="Sunscreen">
                <div class="product-info">
                    <h5>Daily Sunscreen</h5>
                    <p class="text-danger fw-bold">₹349</p>
                    <button class="btn btn-pink w-100">Add to Cart</button>
                </div>
            </div>
        </div>

    </div>
</section>


<!-- OFFER SECTION -->
<section class="offer-section text-center">

    <div class="container">

        <h2>Special Beauty Offer!</h2>

        <p class="lead">
            Get 20% OFF on your first order.
        </p>

        <a href="${pageContext.request.contextPath}/products.jsp"
           class="btn btn-dark btn-lg">
            Explore Products
        </a>

    </div>
</section>


<!-- FOOTER -->
<footer class="footer text-center">

    <h2>GlowCart.</h2>

    <p>Your Beauty, Our Passion.</p>

    <p>© 2026 GlowCart. All Rights Reserved.</p>

</footer>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>
