<%@ Page Title="" Language="C#" MasterPageFile="~/Index.master" AutoEventWireup="true" CodeFile="Index.aspx.cs" Inherits="Index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
  <style>
.offer-slider {
  scroll-snap-type: x mandatory;
  -webkit-overflow-scrolling: touch;
  overflow-x: auto;
  scroll-behavior: smooth; 
}
.offer-card {
  width: 300px;
  min-width: 300px;
  background: #F8F8F8;
  border-radius: 15px;
  scroll-snap-align: start;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
}
.offer-card:hover{
    box-shadow: 2px 7px 10px 2px rgba(0,0,0,0.2);
}
.dotted-top {
  border-top: 1.5px dotted #ccc;
  border-bottom-left-radius: 15px;
  border-bottom-right-radius: 15px;
}

.bg-soft-pink {
  background-color: #fff1f3;
}
.bg-soft-blue {
  background-color: #edf6ff;
}

.nav-arrow {
  width: 38px;
  height: 38px;
  border-radius: 50%;
  background-color: #ff6a00;
  color: white;
  font-size: 18px;
  border: none;
  display: inline-flex;
  align-items: center;
  justify-content: center;
  transition: background 0.3s;
}
.nav-arrow:hover {
  background-color: #e55b00;
}
.copy-icon {
  font-size: 18px;
  color: #444;
  transition: color 0.2s ease-in-out;
}
.copy-icon:hover {
  color: #ff6a00;
}

  </style>

    <section class="bg-half-170 bg-primary">
        <div class="bg-overlay" style="background: url('assets/images/bg/bg1.png') bottom no-repeat;"></div>
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-12">
                    <div class="title-heading text-center">
                        <h3 class="heading display-4 mb-4 fw-bold text-white title-dark">Your Mood Your Menu<br />
                            Let the Feels Decide the Meals!</h3>

                        <p class="para-desc text-white title-dark opacity-75 mx-auto mb-0">
                            Select your mood and let us suggest the perfect dish — because food should match your feelings. Enjoy personalized meals with fast and flexible delivery.
                        </p>

                        <div class="subcribe-form mt-4">
                            <form class="mx-auto">
                                <input type="text" id="searchtext" name="text" class="border rounded-pill ps-4" placeholder="Search by mood or food name">
                                <button type="submit" class="btn btn-warning rounded-pill">Find Food <i class="ri-emotion-happy-fill"></i></button>
                            </form>
                            <!--end form-->
                        </div>
                    </div>

                </div>
                <!--end col-->
            </div>
            <!--end row-->

            <div class="row justify-content-center pt-4">
    <div class="col-12">
        <div class="tiny-six-item-arrow d-flex flex-wrap justify-content-center">
            <asp:Repeater ID="rptCategories" runat="server">
                <ItemTemplate>
                    <div class="tiny-slide col-6 col-sm-4 col-md-3 col-lg-2 p-2">
                        <div class="food-categories p-3 rounded bg-white text-center h-100 d-flex flex-column align-items-center">
                            <asp:Image 
                                ID="imgCat" 
                                runat="server" 
                                ImageUrl='<%# Eval("MoodImage") %>' 
                                CssClass="rounded-pill img-fluid mb-2"
                                AlternateText='<%# Eval("MoodName") %>' />
                            <a href="MoodDishes.aspx?Dishes=<%#Eval("MoodId")%>"class="classname"="fs-6 text-dark categoty-name text-center">
                                <%# Eval("MoodName") %>
                            </a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</div>

    <!--end col-->
</div>
<!--end row-->
    </section>
    <!--end section-->
    <!-- Home End -->
   

<section class="section  py-5">
  <div class="container position-relative">
    <div class="d-flex justify-content-between align-items-center mb-4">
      <h4 class="fw-bold mb-0">Offers</h4>
      <div>
        <button class="btn nav-arrow me-2" id="offerPrev"><i class="ri-arrow-left-line"></i></button>
        <button class="btn nav-arrow" id="offerNext"><i class="ri-arrow-right-line"></i></button>
      </div>
    </div>

    <div class="offer-slider d-flex flex-nowrap overflow-hidden gap-3" id="offerSlider">
      <!-- Offer Card 1 -->
      <div class="offer-card flex-shrink-0">
        <div class="card-body p-4">
          <div class="d-flex justify-content-between align-items-center mb-2">
            <h5 class="fw-bold mb-0">Flat 35% Off</h5>
            <a href="#" class="text-dark copy-icon" title="Copy Code"><i class="ri-file-copy-line"></i></a>
          </div>
          <p class="text-muted mb-2">on total bill</p>
          <p class="fw-semibold"><i class="ri-user-line"></i> @₹10/guest</p>
        </div>
        <div class="card-footer dotted-top bg-soft-pink px-4 py-3">
          <div class="d-flex align-items-center mb-2">
            <span class="fw-bold text-black small me-2"><i class="ri-bookmark-fill me-1"></i>Pre-book offer</span>
            <span class="badge bg-danger text-white small">one EXCLUSIVE</span>
          </div>
          <p class="text-muted small mb-0">Limited slots, buy offer<br>and book your table</p>
        </div>
      </div>
      <!-- Card 2 -->
      <div class="offer-card flex-shrink-0">
        <div class="card-body p-4">
          <div class="d-flex justify-content-between align-items-center mb-2">
            <h5 class="fw-bold mb-0">Flat 30% Off</h5>
            <a href="#" class="text-dark copy-icon" title="Copy Code"><i class="ri-file-copy-line"></i></a>
          </div>
          <p class="text-muted mb-2">on total bill</p>
          <p class="fw-semibold"><i class="ri-user-line"></i> @₹10/guest</p>
        </div>
        <div class="card-footer dotted-top bg-soft-pink px-4 py-3">
          <div class="d-flex align-items-center mb-2">
            <span class="fw-bold text-black small me-2"><i class="ri-bookmark-fill me-1"></i>Pre-book offer</span>
            <span class="badge bg-danger text-white small">one EXCLUSIVE</span>
          </div>
          <p class="text-muted small mb-0">Limited slots, buy offer<br>and book your table</p>
        </div>
      </div>

      <!-- Card 3 -->
      <div class="offer-card flex-shrink-0">
        <div class="card-body p-4">
          <div class="d-flex justify-content-between align-items-center mb-2">
            <h5 class="fw-bold mb-0">Flat 25% Off</h5>
            <a href="#" class="text-dark copy-icon" title="Copy Code"><i class="ri-file-copy-line"></i></a>
          </div>
          <p class="text-muted mb-2">on total bill</p>
        </div>
        <div class="card-footer dotted-top bg-soft-blue px-4 py-3">
          <div class="d-flex align-items-center mb-2">
            <span class="fw-bold small text-black"><i class="ri-walk-line me-1"></i>Walk-in offers</span>
          </div>
          <p class="text-muted small mb-0">Pay restaurant bill via Swiggy app<br>to avail the offer</p>
        </div>
      </div>
        <!--card 4 -->
  <div class="offer-card flex-shrink-0">
    <div class="card-body p-4">
      <div class="d-flex justify-content-between align-items-center mb-2">
        <h5 class="fw-bold mb-0">10% off upto ₹500</h5>
        <a href="#" class="text-dark copy-icon" title="Copy Code"><i class="ri-file-copy-line"></i></a>
      </div>
      <p class="text-muted mb-2">Use HDFCINFINIA | Above ₹3500</p>
    </div>
    <div class="card-footer dotted-top bg-soft-blue px-4 py-3">
      <div class="d-flex align-items-center mb-2">
        <span class="fw-bold small text-black"><i class="ri-walk-line me-1"></i>Walk-in offers</span>
      </div>
      <p class="text-muted small mb-0">Pay restaurant bill via Swiggy app<br>to avail the offer</p>
    </div>
  </div>

                  <!-- Card 5 -->
  <div class="offer-card flex-shrink-0">
    <div class="card-body p-4">
      <div class="d-flex justify-content-between align-items-center mb-2">
        <h5 class="fw-bold mb-0">Flat 10% Cashback</h5>
        <a href="#" class="text-dark copy-icon" title="Copy Code"><i class="ri-file-copy-line"></i></a>
      </div>
      <p class="text-muted mb-2">Flat 10% Cashback | Above ₹100</p>
    </div>
    <div class="card-footer dotted-top bg-soft-blue px-4 py-3">
      <div class="d-flex align-items-center mb-2">
        <span class="fw-bold small text-black"><i class="ri-walk-line me-1"></i>Walk-in offers</span>
      </div>
      <p class="text-muted small mb-0">Pay restaurant bill via Swiggy app<br>to avail the offer</p>
    </div>
  </div>

    </div>
  </div>
</section>

 <section class="section">
    <div class="container">
        <!-- Section Title -->
        <div class="section-title mb-4 pb-2">
            <h3 class="title fw-medium">Dishes Curated for Your Mood</h3>
            <p class="text-muted para-desc mb-0">
                We’ve handpicked meals that match your current mood — fast, fresh, and delivered to your doorstep.
            </p>
        </div>

        <!-- Dishes Grid -->
        <div class="row row-cols-lg-4 row-cols-md-3 row-cols-sm-2 row-cols-1 g-4">
            <asp:Repeater ID="rptDishes" runat="server">
                <ItemTemplate>
                    <div class="col">
                        <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                            <img  src='<%# ResolveUrl("~/" + Eval("FoodImage").ToString()) %>'  class="img-fluid rounded-md dish-img" alt='<%# Eval("FoodName") %>'>
                            <div class="p-3">
                                <span class="badge bg-soft-primary rounded-pill d-inline-flex align-items-center text-8px">
                                                                  <img src='<%# Eval("MoodImage") %>' alt='<%# Eval("MoodName") %>' 
class="rounded-circle me-2" style="width:15px; height:15px; object-fit:cover;"><%# Eval("MoodName") %>
                                </span>
                                <div class="mt-2">
                                    <a href="#" class="text-dark fw-bold dish-name"><%# Eval("FoodName") %></a>
                                    <p class="text-muted mb-0 text-xs"><%# Eval("Quantity") %></p>
                                </div>
                                <div class="d-flex justify-content-between align-items-center mt-2">
                                    <p class="text-sm mb-0 text-primary fw-semibold">₹<%# Eval("Price") %></p>
                                    <a href="#" class="btn btn-sm btn-soft-primary">ADD</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</section>

    <!--end section-->


        <section class="section bg-light" style="background: url('assets/images/bg/cta1.png') center center no-repeat;">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col">
                    <div class="text-center pb-4">
                        <h4 class="display-5 mb-4 fw-bold">Better food for
                            <br>
                            more people</h4>
                        <p class="para-desc text-muted mx-auto mb-0">We offer flexible delivery options tailored to your needs—whether it's urgent same-day supplies, or specialty products.</p>
                    </div>

                    <div class="mt-5 p-4 bg-white shadow rounded-lg">
                        <div class="row">
                            <div class="col-lg-3 col-md-6 col-12 py-3">
                                <div class="counter-box text-center">
                                    <h2 class="mb-0 fw-semibold">1.5 Lacs+</h2>
                                    <h6 class="counter-head text-muted fw-normal">Restaurants</h6>
                                </div>
                                <!--end counter box-->
                            </div>
                            <!--end col-->

                            <div class="col-lg-3 col-md-6 col-12 py-3">
                                <div class="counter-box text-center">
                                    <h2 class="mb-0 fw-semibold">20 Million+</h2>
                                    <h6 class="counter-head text-muted fw-normal">App Users</h6>
                                </div>
                                <!--end counter box-->
                            </div>
                            <!--end col-->

                            <div class="col-lg-3 col-md-6 col-12 py-3">
                                <div class="counter-box text-center">
                                    <h2 class="mb-0 fw-semibold">1000+</h2>
                                    <h6 class="counter-head text-muted fw-normal">Cities</h6>
                                </div>
                                <!--end counter box-->
                            </div>
                            <!--end col-->

                            <div class="col-lg-3 col-md-6 col-12 py-3">
                                <div class="counter-box text-center">
                                    <h2 class="mb-0 fw-semibold">5 Billion+</h2>
                                    <h6 class="counter-head text-muted fw-normal">Orders Delivered</h6>
                                </div>
                                <!--end counter box-->
                            </div>
                            <!--end col-->
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!--end section-->



    <section class="section">
        <div class="container">
            <div class="row">
                <div class="col-12">
                    <div class="section-title mb-4 pb-2">
                        <h3 class="title fw-medium mb-2">Explore Food Dishes</h3>
                        <p class="text-muted para-desc mb-0">Please select your favorite Food Dishes.</p>
                    </div>
                </div>
                <!--end col-->
            </div>
            <!--end row-->

            <div class="row row-cols-xl-5 row-cols-lg-4 row-cols-md-3 row-cols-sm-2 row-cols-1 g-4">

                <div class="col">
                    <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                        <img src="assets/images/dishes/delicious-cake.jpg" class="img-fluid rounded-md dish-img" alt="">

                        <div class="p-3">
                            <span class="badge bg-soft-primary rounded-pill d-inline-flex align-items-center text-8px"><i class="ri-time-line me-1"></i>15 MINS</span>

                            <div class="mt-2">
                                <a href="shop-item-detail.html" class="text-dark dish-name">Delicious Cake</a>

                                <p class="text-muted mb-0 text-xs">500 Gram</p>
                            </div>

                            <div class="d-flex justify-content-between align-items-center mt-2">
                                <div>
                                    <p class="text-sm mb-0">$29</p>
                                </div>

                                <a href="shop-cart.html" class="btn btn-sm btn-soft-primary">ADD</a>
                            </div>
                        </div>
                    </div>
                </div>
                <!--end col-->

                <div class="col">
                    <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                        <img src="assets/images/dishes/delicious-pasta.jpg" class="img-fluid rounded-md dish-img" alt="">

                        <div class="p-3">
                            <span class="badge bg-soft-primary rounded-pill d-inline-flex align-items-center text-8px"><i class="ri-time-line me-1"></i>15 MINS</span>

                            <div class="mt-2">
                                <a href="shop-item-detail.html" class="text-dark dish-name">Delicious Pasta</a>

                                <p class="text-muted mb-0 text-xs">500 Gram</p>
                            </div>

                            <div class="d-flex justify-content-between align-items-center mt-2">
                                <div>
                                    <p class="text-sm mb-0">$29</p>
                                </div>

                                <a href="shop-cart.html" class="btn btn-sm btn-soft-primary">ADD</a>
                            </div>
                        </div>
                    </div>
                </div>
                <!--end col-->

                <div class="col">
                    <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                        <img src="assets/images/dishes/delicious-pizza.jpg" class="img-fluid rounded-md dish-img" alt="">

                        <div class="p-3">
                            <span class="badge bg-soft-primary rounded-pill d-inline-flex align-items-center text-8px"><i class="ri-time-line me-1"></i>15 MINS</span>

                            <div class="mt-2">
                                <a href="shop-item-detail.html" class="text-dark dish-name">Delicious Pizza</a>

                                <p class="text-muted mb-0 text-xs">500 Gram</p>
                            </div>

                            <div class="d-flex justify-content-between align-items-center mt-2">
                                <div>
                                    <p class="text-sm mb-0">$29</p>
                                </div>

                                <a href="shop-cart.html" class="btn btn-sm btn-soft-primary">ADD</a>
                            </div>
                        </div>
                    </div>
                </div>
                <!--end col-->

                <div class="col">
                    <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                        <img src="assets/images/dishes/chocolate-tart.jpg" class="img-fluid rounded-md dish-img" alt="">

                        <div class="p-3">
                            <span class="badge bg-soft-primary rounded-pill d-inline-flex align-items-center text-8px"><i class="ri-time-line me-1"></i>15 MINS</span>

                            <div class="mt-2">
                                <a href="shop-item-detail.html" class="text-dark dish-name">Chocolate Tart</a>

                                <p class="text-muted mb-0 text-xs">500 Gram</p>
                            </div>

                            <div class="d-flex justify-content-between align-items-center mt-2">
                                <div>
                                    <p class="text-sm mb-0">$29</p>
                                </div>

                                <a href="shop-cart.html" class="btn btn-sm btn-soft-primary">ADD</a>
                            </div>
                        </div>
                    </div>
                </div>
                <!--end col-->



                <div class="col">
                    <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                        <img src="assets/images/dishes/guacamole.jpg" class="img-fluid rounded-md dish-img" alt="">

                        <div class="p-3">
                            <span class="badge bg-soft-primary rounded-pill d-inline-flex align-items-center text-8px"><i class="ri-time-line me-1"></i>15 MINS</span>

                            <div class="mt-2">
                                <a href="shop-item-detail.html" class="text-dark dish-name">Guacamole</a>

                                <p class="text-muted mb-0 text-xs">500 Gram</p>
                            </div>

                            <div class="d-flex justify-content-between align-items-center mt-2">
                                <div>
                                    <p class="text-sm mb-0">$29</p>
                                </div>

                                <a href="shop-cart.html" class="btn btn-sm btn-soft-primary">ADD</a>
                            </div>
                        </div>
                    </div>
                </div>
                <!--end col-->
            </div>
            <!--end row-->
        </div>
        <!--end container-->

        <div class="container mt-100 mt-60">
            <div class="row justify-content-center">
                <div class="col-lg-9">
                    <div class="section-title text-center">
                        <h3 class="title fw-medium mb-3">Frequently Asked Questions</h3>
                        <p class="text-muted para-desc mx-auto mb-0">
                            Got questions about how mood-based ordering works or how your meals get delivered? We've got you covered!
                        </p>
                    </div>

                    <div class="accordion mt-4 pt-2" id="faqAccordion">

                        <!-- Q1 -->
                        <div class="accordion-item rounded shadow">
                            <h2 class="accordion-header" id="faqOne">
                                <button class="accordion-button border-0 bg-white shadow" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne" aria-expanded="true" aria-controls="collapseOne">
                                    How does mood-based food ordering work?
                                </button>
                            </h2>
                            <div id="collapseOne" class="accordion-collapse border-0 collapse show" aria-labelledby="faqOne" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-muted">
                                    You simply select your current mood (e.g., Happy, Tired, Romantic), and our smart system recommends dishes that suit your vibe. Just pick, order, and enjoy!
                                </div>
                            </div>
                        </div>

                        <!-- Q2 -->
                        <div class="accordion-item rounded shadow mt-2">
                            <h2 class="accordion-header" id="faqTwo">
                                <button class="accordion-button border-0 bg-white shadow collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo" aria-expanded="false" aria-controls="collapseTwo">
                                    Can I customize the recommendations?
                                </button>
                            </h2>
                            <div id="collapseTwo" class="accordion-collapse border-0 collapse" aria-labelledby="faqTwo" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-muted">
                                    Yes! You can filter by cuisine, spice level, dietary needs (like vegan or low-carb), and even delivery time to refine your mood-based suggestions.
                                </div>
                            </div>
                        </div>

                        <!-- Q3 -->
                        <div class="accordion-item rounded shadow mt-2">
                            <h2 class="accordion-header" id="faqThree">
                                <button class="accordion-button border-0 bg-white shadow collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree" aria-expanded="false" aria-controls="collapseThree">
                                    How do I know if a dish matches my selected mood?
                                </button>
                            </h2>
                            <div id="collapseThree" class="accordion-collapse border-0 collapse" aria-labelledby="faqThree" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-muted">
                                    Each dish is tagged with mood indicators based on its ingredients, popularity, and customer feedback. You’ll see labels like "Feel Good", "Comfort Food", or "Energy Boost".
                                </div>
                            </div>
                        </div>

                        <!-- Q4 -->
                        <div class="accordion-item rounded shadow mt-2">
                            <h2 class="accordion-header" id="faqFour">
                                <button class="accordion-button border-0 bg-white shadow collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFour" aria-expanded="false" aria-controls="collapseFour">
                                    Can I schedule my mood-based delivery in advance?
                                </button>
                            </h2>
                            <div id="collapseFour" class="accordion-collapse border-0 collapse" aria-labelledby="faqFour" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-muted">
                                    Absolutely! You can choose “Order Later” and set your preferred delivery time, even for mood-based recommendations.
                                </div>
                            </div>
                        </div>

                        <!-- Q5 -->
                        <div class="accordion-item rounded shadow mt-2">
                            <h2 class="accordion-header" id="faqFive">
                                <button class="accordion-button border-0 bg-white shadow collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseFive" aria-expanded="false" aria-controls="collapseFive">
                                    How can I track my food delivery?
                                </button>
                            </h2>
                            <div id="collapseFive" class="accordion-collapse border-0 collapse" aria-labelledby="faqFive" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-muted">
                                    Once your order is placed, you’ll receive real-time tracking updates via SMS and on your dashboard. You’ll know exactly when your food leaves the kitchen and reaches you.
                                </div>
                            </div>
                        </div>

                        <!-- Q6 -->
                        <div class="accordion-item rounded shadow mt-2">
                            <h2 class="accordion-header" id="faqSix">
                                <button class="accordion-button border-0 bg-white shadow collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseSix" aria-expanded="false" aria-controls="collapseSix">
                                    Can I suggest a dish to be added for a specific mood?
                                </button>
                            </h2>
                            <div id="collapseSix" class="accordion-collapse border-0 collapse" aria-labelledby="faqSix" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-muted">
                                    Yes, we welcome suggestions! Go to the “Suggest a Dish” section in your profile and tell us what mood it suits — our team will review and consider it for future additions.
                                </div>
                            </div>
                        </div>

                        <!-- Q7 -->
                        <div class="accordion-item rounded shadow mt-2">
                            <h2 class="accordion-header" id="faqSeven">
                                <button class="accordion-button border-0 bg-white shadow collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseSeven" aria-expanded="false" aria-controls="collapseSeven">
                                    How do you ensure food quality and freshness?
                                </button>
                            </h2>
                            <div id="collapseSeven" class="accordion-collapse border-0 collapse" aria-labelledby="faqSeven" data-bs-parent="#faqAccordion">
                                <div class="accordion-body text-muted">
                                    We only partner with verified restaurants and cloud kitchens. Every dish is freshly prepared, packed with hygiene protocols, and delivered hot and safely.
                                </div>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>

    </section>
    <!--end section-->
    <!-- End -->

    <div class="container-fluid px-0">
        <!-- Use container-fluid for full width -->
        <div class="row gx-0">
            <!-- Remove gutter -->
            <div class="col-12">
                <div class="restaurant-card position-relative overflow-hidden bg-white shadow rounded-md">
                    <img src="assets/images/1.png" class="img-fluid dish-img" alt="Banner Image"
                        style="width: 100%; height: auto; object-fit: cover;">
                </div>
            </div>
        </div>
    </div>
    <script>
        const offerSlider = document.getElementById('offerSlider');
        document.getElementById('offerPrev').addEventListener('click', () => {
            offerSlider.scrollBy({ left: -310, behavior: 'smooth' });
        });
        document.getElementById('offerNext').addEventListener('click', () => {
            offerSlider.scrollBy({ left: 310, behavior: 'smooth' });
        });
    </script>


</asp:Content>


