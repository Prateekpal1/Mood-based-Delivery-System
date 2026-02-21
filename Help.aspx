<%@ Page Title="" Language="C#" MasterPageFile="~/Index.master" AutoEventWireup="true" CodeFile="Help.aspx.cs" Inherits="Help" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
  <style>
    body {
      background-color: #37718e;
      font-family: 'Segoe UI', sans-serif;
    }
    .card-custom {
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      overflow: hidden;
    }
    .left-menu {
      background: #f5f7fa;
      padding: 20px;
    }
    .left-menu ul {
      list-style: none;
      padding-left: 0;
    }
    .left-menu ul li {
      margin: 15px 0;
      cursor: pointer;
      font-weight: 500;
    }
    .left-menu ul li.active {
      font-weight: bold;
      border-left: 4px solid #37718e;
      padding-left: 10px;
    }
    .accordion-button {
      border: none !important;
      box-shadow: none !important;
    }
    .accordion-button:not(.collapsed) {
      color: #ff6200;
      background-color: transparent;
    }
    .accordion-item {
      border: none;
      border-bottom: 1px solid #dee2e6;
    }
    .accordion-body {
      border-top: none !important;
    }
    .help-section {
      : 250px; /* increased padding for fixed navbar */
    }
  </style>
<div class="container py-5 help-section">
  <div class="text-white mt-74">
    <h2><strong>Help & Support</strong></h2>
    <p class="lead">Let's take a step ahead and help you better.</p>
  </div>

  <div class="card card-custom">
    <div class="row g-0">
      <!-- Left Sidebar -->
      <div class="col-md-4 left-menu">
        <ul>
          <li class="active">User Onboarding</li>
          <li>Order Related</li>
          <li>Payment & Refund</li>
          <li>Delivery Support</li>
          <li>FAQs</li>
        </ul>
      </div>

      <!-- Right Content -->
      <div class="col-md-8 p-4">
        <h5 class="fw-bold">User Onboarding</h5>

        <div class="accordion mt-3" id="accordionHelp">
          <div class="accordion-item">
            <h2 class="accordion-header" id="q1">
              <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#a1">
                How to register for Mood-Based Food Delivery?
              </button>
            </h2>
            <div id="a1" class="accordion-collapse collapse" data-bs-parent="#accordionHelp">
              <div class="accordion-body">
                Simply click on "Register", fill in your mood, address, and preferences. You're ready to receive recommendations!
              </div>
            </div>
          </div>

          <div class="accordion-item">
            <h2 class="accordion-header" id="q2">
              <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#a2">
                What documents are required to become a food partner?
              </button>
            </h2>
            <div id="a2" class="accordion-collapse collapse" data-bs-parent="#accordionHelp">
              <div class="accordion-body">
                Basic KYC documents like Aadhar, PAN, and FSSAI license are required for restaurant partners.
              </div>
            </div>
          </div>

          <div class="accordion-item">
            <h2 class="accordion-header" id="q3">
              <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#a3">
                Can I update my delivery address anytime?
              </button>
            </h2>
            <div id="a3" class="accordion-collapse collapse" data-bs-parent="#accordionHelp">
              <div class="accordion-body">
                Yes, you can update your delivery address anytime from your profile settings.
              </div>
            </div>
          </div>

          <div class="accordion-item">
            <h2 class="accordion-header" id="q4">
              <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#a4">
                Is mood-based recommendation free to use?
              </button>
            </h2>
            <div id="a4" class="accordion-collapse collapse" data-bs-parent="#accordionHelp">
              <div class="accordion-body">
                Yes, all mood-based food suggestions are free. You only pay for the food you order.
              </div>
            </div>
          </div>

        </div>
      </div><!-- end right col -->
    </div>
  </div>
</div>




</asp:Content>

