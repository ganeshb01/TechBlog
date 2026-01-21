<nav class="navbar navbar-expand-lg navbar-dark primary-background" >
  <div class="container-fluid">
    <a href="index.jsp" class="navbar-brand">
      <span class="fa fa-bullseye"></span> TechBlog
    </a>

    <!-- Toggle button for mobile -->
    <button
      class="navbar-toggler"
      type="button"
      data-bs-toggle="collapse"
      data-bs-target="#navbarNavDropdown"
      aria-controls="navbarNavDropdown"
      aria-expanded="false"
      aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- Collapsible content -->
    <div class="collapse navbar-collapse" id="navbarNavDropdown">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link active" href="#"><span class="fa fa-code"></span> LearnWithGanesh</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="#"><span class="fa fa-bullhorn"></span> Features</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="#"><span class="fa fa-address-book-o"></span> Contact</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="login_page.jsp"><span class="fa fa-user-circle"></span> Login</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="register_page.jsp"><span class="fa fa-user-plus"></span> Sign Up</a>
        </li>
        <li class="nav-item dropdown">
          <a
            class="nav-link dropdown-toggle"
            href="#"
            role="button"
            data-bs-toggle="dropdown"
            aria-expanded="false">
            <span class="fa fa-gears"></span> Categories
          </a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="#">Programming Language</a></li>
            <li><a class="dropdown-item" href="#">Project Implementation</a></li>
            <li><a class="dropdown-item" href="#">Data Structure</a></li>
          </ul>
        </li>
      </ul>

      <!-- Search form inside navbar-collapse -->
      <form class="d-flex mt-2 mt-lg-0" role="search">
        <input
          class="form-control me-2"
          type="search"
          placeholder="Search"
          aria-label="Search">
        <button class="btn btn-outline-light" type="submit">Search</button>
      </form>
    </div>
  </div>
</nav>
