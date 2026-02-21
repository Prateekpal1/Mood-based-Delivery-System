<%@ Page Title="" Language="C#" MasterPageFile="~/Index.master" AutoEventWireup="true" CodeFile="Menu.aspx.cs" Inherits="Menu" %>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    
<style>
/* ================= CATEGORY BOX STYLING ================= */
.category-box {
  background: #fff;
  border-radius: 20px;
  box-shadow: 0 4px 20px rgba(0,0,0,0.1);
  padding: 25px 30px;
  font-family: 'Poppins', sans-serif;
  width: 100%;
}
.category-title {
  font-size: 20px;
  font-weight: 700;
  margin-bottom: 20px;
}
.category-list { list-style: none; margin: 0; padding: 0; }
.category-list li { margin: 14px 0; }
.category-list a {
  display: flex; align-items: center;
  text-decoration: none; color: #333; font-weight: 500;
  padding: 6px 0; transition: all 0.3s ease; position: relative;
}
.category-list a .left { display: flex; align-items: center; gap: 8px; flex: 1; }
.category-list a .count { color: #777; font-weight: 400; margin-left: auto; }
.category-list a .icon {
  display: flex; align-items: center; justify-content: center;
  background: rgba(255,102,0,0.1); color: #ff6600;
  border-radius: 50%; width: 20px; height: 20px; font-size: 12px;
}
.category-list a::after {
  content: ""; position: absolute; bottom: 0; left: 0;
  height: 2px; width: 0%; background-color: #ff6600;
  transition: width 0.4s ease;
}
.category-list a:hover::after,
.category-list a.active::after { width: 100%; }

/* ================= RESULTS BAR & VIEW TOGGLE ================= */
.results-bar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  border: 1px solid #ddd;
  padding: 12px 20px;
  border-radius: 8px;
  margin-bottom: 20px;
}
.results-bar select {
  border: none;
  background: none;
  font-size: 16px;
  cursor: pointer;
}
.view-icons {
  display: flex;
  gap: 10px;
}
.view-icons i {
  cursor: pointer;
  font-size: 20px;
  padding: 6px;
  border-radius: 4px;
}
.view-icons i.active {
  color: #c29d59; /* your gold theme color */
}
.food-container {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
  gap: 20px;
}
.food-item {
  border: 1px solid #ddd;
  border-radius: 8px;
  overflow: hidden;
  background: #fff;
  transition: 0.3s;
}
.food-item img {
  width: 100%;
  height: 160px;
  object-fit: cover;
}
.food-info { padding: 10px; }

/* List View */
.list-view {
  display: flex;
  flex-direction: column;
  gap: 15px;
}
.list-view .food-item {
  display: flex;
  align-items: center;
}
.list-view .food-item img {
  width: 200px;
  height: 130px;
  border-radius: 8px 0 0 8px;
}
.list-view .food-info { padding: 15px; }
</style>


<!-- Start Hero -->
<section class="bg-half-170 d-table w-100" style="background: url('assets/images/pages.jpg') center center;">
    <div class="bg-overlay opacity-8"></div>
    <div class="container">
        <div class="row mt-5 justify-content-center">
            <div class="col-12">
                <div class="title-heading text-center">
                    <h3 class="heading sub-heading fw-semibold mb-0 sub-heading text-white title-dark">
                        Restaurant Menu
                    </h3>
                </div>
            </div>
        </div>
        <div class="position-middle-bottom">
            <nav aria-label="breadcrumb" class="d-block">
                <ul class="breadcrumb breadcrumb-muted mb-0 p-0">
                    <li class="breadcrumb-item"><a href="index.html">Fodie Feels</a></li>
                    <li class="breadcrumb-item active" aria-current="page">Menu</li>
                </ul>
            </nav>
        </div>
    </div>
</section>
<!-- End Hero -->

<!-- Start Products -->
<section class="section">
  <div class="container-fluid">
    <div class="row">

      <!-- LEFT COLUMN -->
      <div class="col-lg-3 col-md-4 mb-4">
        <div class="category-box">
          <h3 class="category-title">Categories</h3>
          <asp:Repeater ID="rptCategory" runat="server">
    <HeaderTemplate>
        <ul class="category-list">
    </HeaderTemplate>

   <ItemTemplate>
    <li>
        <a href="#">
            <span class="left">
                <span class="icon">
                    <i class="ri-check-fill"></i>
                </span>
                <%# Eval("MoodName") %>
            </span>
            <span class="count">
                (<asp:Label ID="lblFoodCount" runat="server" Text="0"></asp:Label>)
            </span>
        </a>
    </li>
</ItemTemplate>


    <FooterTemplate>
        </ul>
    </FooterTemplate>
</asp:Repeater>

        </div>
      </div>

      <!-- RIGHT COLUMN -->
      <div class="col-lg-9 col-md-8">
        
        <!-- 🔸 RESULTS BAR WITH VIEW TOGGLE -->
        <div class="results-bar">
         <h4>Delicious Food Items</h4>
          <div style="display:flex; align-items:center; gap:20px;">
           
            <div class="view-icons">
            <div id="Div1">Showing 1–16 of 38 results</div>
            </div>
          </div>
        </div>

        <!-- MENU ITEMS -->
          <div id="foodContainer" class="food-container">
              <asp:Repeater ID="rptDishes" runat="server">
                  <ItemTemplate>
                      <div class="col">
                          <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                              <img src='<%# ResolveUrl("~/" + Eval("FoodImage").ToString()) %>' class="img-fluid rounded-md dish-img"
                                  alt='<%# Eval("FoodName") %>'>
                              <div class="p-3"><span class="badge bg-soft-primary rounded-pill d-inline-flex align-items-center text-8px">
                                  <img src='<%# Eval("MoodImage") %>' alt='<%# Eval("MoodName") %>' class="rounded-circle me-2"
                                      style="width: 15px; height: 15px; object-fit: cover;">
                                  <%# Eval("MoodName") %> </span>
                                  <div class="mt-2"><a href="#" class="text-dark fw-bold dish-name"><%# Eval("FoodName") %></a>
                                      <p class="text-muted mb-0 text-xs"><%# Eval("Quantity") %></p>
                                  </div>
                                  <div class="d-flex justify-content-between align-items-center mt-2">
                                      <p class="text-sm mb-0 text-primary fw-semibold">₹<%# Eval("Price") %></p>
                                      <a href="#" class="btn btn-sm btn-soft-primary">ADD</a> </div>
                              </div>
                          </div>
                      </div>
                  </ItemTemplate>
              </asp:Repeater>
          </div>

          <!-- PAGINATION -->
        <div class="row">
          <div class="col-12 mt-4">
            <ul class="pagination mb-0">
              <li class="page-item">
                <a class="page-link rounded-pill mx-1" href="#" aria-label="Previous">
                  <span aria-hidden="true"><i class="ri-arrow-left-fill"></i></span>
                </a>
              </li>
              <li class="page-item"><a class="page-link rounded-pill mx-1" href="#">1</a></li>
              <li class="page-item active"><a class="page-link rounded-pill mx-1" href="#">2</a></li>
              <li class="page-item"><a class="page-link rounded-pill mx-1" href="#">3</a></li>
              <li class="page-item">
                <a class="page-link rounded-pill mx-1" href="#" aria-label="Next">
                  <span aria-hidden="true"><i class="ri-arrow-right-fill"></i></span>
                </a>
              </li>
            </ul>
          </div>
        </div>

      </div>
    </div>
  </div>
</section>
<!-- End Products -->

<script>
  const container = document.getElementById('foodContainer');
  const gridBtn = document.getElementById('gridView');
  const listBtn = document.getElementById('listView');

    gridBtn.addEventListener('click', () => {
        gridBtn.classList.add('active');
    listBtn.classList.remove('active');
    container.className = 'food-container';
    });

    listBtn.addEventListener('click', () => {
        listBtn.classList.add('active');
    gridBtn.classList.remove('active');
    container.className = 'food-container list-view';
    });
</script>

</asp:Content>
