<?php
session_start();
require_once "connect.php";

$q   = trim($_GET['q'] ?? '');
$cat = (int)($_GET['cat'] ?? 0);

/* Load categories for dropdown */
$cats = [];
$res = $conn->query("SELECT category_id, category_name FROM categories ORDER BY category_name");
while ($row = $res->fetch_assoc()) $cats[] = $row;

/* Build products query with optional filters */
$sql = "
  SELECT p.product_name, p.price, p.image_path, p.stock_qty, c.category_name, p.product_id
  FROM products p
  JOIN categories c ON c.category_id = p.category_id
  WHERE p.status='Active'
";

$types = "";
$params = [];

if ($q !== "") {
  $sql .= " AND (p.product_name LIKE ? OR c.category_name LIKE ?) ";
  $search = "%{$q}%";
  $types .= "ss";
  $params[] = $search;
  $params[] = $search;
}

if ($cat > 0) {
  $sql .= " AND p.category_id = ? ";
  $types .= "i";
  $params[] = $cat;
}

$sql .= " ORDER BY p.product_id DESC ";

$stmt = $conn->prepare($sql);

if (!empty($params)) {
  $stmt->bind_param($types, ...$params);
}

$stmt->execute();
$products = $stmt->get_result();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Island Link</title>
    <!-- Bootstrap CSS Link -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous"> 
    <!--Internal CSS  -->
    <style>
        /* navbart text */
        .nav-link {
            color: #f59e0b;
        }
        .nav-link:hover {
            color: #ffffff !important;
        }
        .hero-image-box{
            width: 100%;
            display: flex;
            justify-content: flex-end; 
            align-items: center;
        }
        .hero-image-box img{
            width: 100%;
            max-width: 900px;  
            height: auto;
            object-fit: contain;
        }
        .hero-wrap{
            background:#FFEAC7;
        }

        .product-card{
            border-radius:8px;
            transition:all .25s ease;
        }

        .product-card:hover{
        transform:translateY(-4px);
        box-shadow:0 20px 40px rgba(0,0,0,.08);
        }

        

        /* category */
        .product-category{
            color:#9EA4AA;
            font-size:11px;
        }

        /* title */
        .product-title{
            font-weight:500;
            color:#1e2a37;
            font-size:18px;
        }

        /* stock text */
        .product-stock{
            color:#28a745;
            margin-top:20px;
            font-weight:600;
            font-size:12px;
        }
        .stock{
            color:#EF2E3E;
        }

        /* price */
        .product-price{
            color:#6c757d;
            font-weight:500;
            font-size:15px;
        }

        /* button */
        .btn-cart{
            border:1px solid #E5E2E2;
            color:#f59e0b;
            background:transparent;
            font-weight:500;
            padding:10px;
        }

        .btn-cart:hover{
            background:#f59e0b;
            color:#fff;
        }

    </style>
</head>
<body>
    <!-- Navbar -->
    <div class="container-fluid p-0">
        <!-- First Container -->
        <nav class="navbar navbar-expand-lg p-4" style = "background-color:#1e2a37;">
            <img src="Images/ISDN_logo.svg" alt="" srcset="">
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav mr-auto">

                <li class="nav-item active">
                    <a class="nav-link" href="#">Home <span class="sr-only">(current)</span></a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="#">Products</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="#">Contact</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="cart/cart.php">
                    <img src="Images\Cart.svg" alt="" srcset="">    
                    <i class="fa fa-shopping-cart" aria-hidden="true"></i><sup>1</sup></a>
                </li>
                
                <li class="nav-item">
                    <a class="nav-link" href="#">Total Price:100/-</a>
                </li>

                </ul>
                <form class="form-inline my-2 my-lg-0" method="GET" action="index.php">

                    <input class="form-control mr-2" type="search" name="q"
                            placeholder="Search products..." aria-label="Search"
                            value="<?php echo htmlspecialchars($q); ?>">

                    <select class="form-control mr-2" name="cat" style="min-width:180px;">
                        <option value="0">All Categories</option>
                        <?php foreach($cats as $c): ?>
                        <option value="<?php echo (int)$c['category_id']; ?>"
                            <?php echo ($cat==(int)$c['category_id']) ? 'selected' : ''; ?>>
                            <?php echo htmlspecialchars($c['category_name']); ?>
                        </option>
                        <?php endforeach; ?>
                    </select>

                    <button class="btn btn-outline-warning my-2 my-sm-0" type="submit">Filter</button>

                </form>
            </div>
        </nav>
    
        <!-- Second Container -->
        <nav class="navbar navbar-expand-lg navbar-dark" style="background-color:#f59e0b;">

            <ul class="navbar-nav me-auto">

                <!-- Welcome Text -->
                <li class="nav-item">
                <a class="nav-link link" href="#" style="color:#1e2a37; font-weight:500;">
                    <?php if(isset($_SESSION['user_id']) && (int)($_SESSION['role_id'] ?? 0) == 5): ?>
                    Welcome <?php echo htmlspecialchars($_SESSION['full_name'] ?? 'Customer'); ?>
                    <?php else: ?>
                    Welcome Guest
                    <?php endif; ?>
                </a>
                </li>

                <!-- Login / My Account -->
                <li class="nav-item">
                <?php if(isset($_SESSION['user_id']) && (int)($_SESSION['role_id'] ?? 0) == 5): ?>
                    <a class="nav-link link" href="Customer/dashboard.php" style="color:#1e2a37; font-weight:500;">
                    My Account
                    </a>
                <?php else: ?>
                    <a class="nav-link link" href="Login/index.php" style="color:#1e2a37; font-weight:500;">
                    Login
                    </a>
                <?php endif; ?>
                </li>

            </ul>

        </nav>

    <!-- Hero Section/ Third Container -->
    <section class="hero-wrap">
        <div class="container">
            <div class="row align-items-center">

            <!-- LEFT CONTENT -->
            <div class="col-lg-5">
                <h1 class="mb-3" style="font-size:60px; font-weight:700;">
                Shop Products <br> Online
                </h1>

                <p class="hero-subtitle">
                Explore our wide range of packaged foods, <br>
                beverages, and household essentials.
                </p>
            </div>

            <!-- RIGHT IMAGE -->
            <div class="col-lg-7">
                <div class="hero-image-box">
                <img src="Images/Hero.svg" alt="Hero Image" class="img-fluid">
                </div>
            </div>

            </div>
        </div>
    </section> 
    
    <!-- Fourth Container / Product Catalogue Section -->

    <?php if(!$products || $products->num_rows == 0): ?>
        <div class="alert alert-warning m-4">No products found in DB.</div>
    <?php endif; ?>

    <section class="py-5" style="background:#f8f9fa;">
        <div class="container">
            <div class="row">
                <?php while($p = $products->fetch_assoc()):
                    $inStock = ((int)$p['stock_qty'] > 0);
                ?>
                    <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                    <div class="card product-card shadow-sm border-0">

                        <img
                        src="<?php echo htmlspecialchars($p['image_path'] ?: 'Images/default.png'); ?>"
                        class="card-img-top p-4"
                        alt="<?php echo htmlspecialchars($p['product_name']); ?>"
                        >

                        <div class="card-body text-left">
                        <p class="product-category mb-1"><?php echo htmlspecialchars($p['category_name']); ?></p>

                        <h6 class="product-title mb-2"><?php echo htmlspecialchars($p['product_name']); ?></h6>

                        <p class="product-stock mb-2 <?php echo $inStock ? '' : 'stock'; ?>">
                            <?php echo $inStock ? 'In Stock' : 'Out of Stock'; ?>
                        </p>

                        <h5 class="product-price mb-3">
                            LKR <?php echo number_format((float)$p['price'], 2); ?>
                        </h5>

                        <form method="POST" action="cart/cart_add.php">
                            <input type="hidden" name="product_id" value="<?php echo (int)$p['product_id']; ?>">
                            <input type="hidden" name="qty" value="1">
                            <button class="btn btn-cart w-100" <?php echo $inStock ? '' : 'disabled'; ?>>
                                Add to Cart
                            </button>
                        </form>
                        
                        </div>

                    </div>
                    </div>
                <?php endwhile; ?>
            </div>
        </div>
    </section>

    <?php if($q !== "" || $cat > 0): ?>
        <div class="container mt-3">
            <div class="text-muted">
            Filters:
            <?php if($q !== ""): ?> <b><?php echo htmlspecialchars($q); ?></b><?php endif; ?>
            <?php if($cat > 0): ?> <span class="ml-2">Category selected</span><?php endif; ?>
            <a href="index.php" class="ml-3">Clear</a>
            </div>
        </div>
    <?php endif; ?>

<!-- Bootstrap js Link -->
<script src="https://code.jquery.com/jquery-3.3.1.slim.min.js" integrity="sha384-q8i/X+965DzO0rT7abK41JStQIAqVgRVzpbzo5smXKp4YfRvH+8abtTE1Pi6jizo" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.14.7/dist/umd/popper.min.js" integrity="sha384-UO2eT0CpHqdSJQ6hJty5KVphtPhzWj9WO1clHTMGa3JDZwrnQq4sF86dIHNDz0W1" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.3.1/dist/js/bootstrap.min.js" integrity="sha384-JjSmVgyd0p3pXB1rRibZUAYoIIy6OrQ6VrjIEaFf/nJGzIxFDsf4x0xIM+B07jRM" crossorigin="anonymous"></script> 
</body>

</html>





