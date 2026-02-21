<%@ Page Title="" Language="C#" MasterPageFile="~/Index.master" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

    
        <!-- Start Hero -->
        <section class="bg-home d-flex align-items-center bg-light">
            <div class="container mt-md-5">
                <div class="row g-4 align-items-center">
                    <div class="col-lg-5 col-md-6">
                        <div class="bg-white px-4 py-5 rounded shadow">
                            <h4 class="card-title mb-4">Contact Us</h4>
                            <form method="post" name="myForm" id="myForm" onsubmit="return validateForm()">
                                <p id="error-msg" class="mb-0"></p>
                                <div id="simple-msg"></div>
                                <div class="row g-3">
                                    <div class="col-12">
                                        <label class="form-label fw-normal">Your Name <span class="text-danger">*</span></label>
                                        <input name="name" id="name" type="text" class="form-control" placeholder="Name :">
                                    </div>

                                    <div class="col-12">
                                        <label class="form-label fw-normal">Your Email <span class="text-danger">*</span></label>
                                        <input name="email" id="email" type="email" class="form-control" placeholder="Email :">
                                    </div><!--end col-->

                                    <div class="col-12">
                                        <label class="form-label fw-normal">Subject</label>
                                        <input name="subject" id="subject" class="form-control" placeholder="Subject :">
                                    </div><!--end col-->

                                    <div class="col-12">
                                        <label class="form-label fw-normal">Comments <span class="text-danger">*</span></label>
                                        <textarea name="comments" id="comments" rows="4" class="form-control" placeholder="Message :"></textarea>
                                    </div>
                                </div>

                                <div class="row mt-3">
                                    <div class="col-12">
                                        <div class="d-grid">
                                            <button type="submit" id="submit" name="send" class="btn btn-primary">Send Message</button>
                                        </div>
                                    </div><!--end col-->
                                </div><!--end row-->
                            </form>
                        </div>
                    </div><!--end col-->

                    <div class="col-lg-7 col-md-6">
                        <div class="section-title ms-lg-5">
                            <h3 class="title fw-medium mb-3">Have questions? <br> Get in touch!</h3>
                            <p class="text-muted para-desc mb-0">We offer flexible delivery options tailored to your needs—whether it's urgent same-day supplies, or specialty products.</p>
                            
                            <div class="d-flex contact-detail align-items-center mt-3">
                                <div class="icon">
                                    <i class="ri-mail-line fs-5 me-2"></i>
                                </div>
                                <div class="flex-1 content">
                                    <h6 class="fw-normal mb-0">Email</h6>
                                    <a href="mailto:contact@example.com" class="text-primary small">contact@example.com</a>
                                </div>
                            </div>
                            
                            <div class="d-flex contact-detail align-items-center mt-3">
                                <div class="icon">
                                    <i class="ri-phone-line fs-5 me-2"></i>
                                </div>
                                <div class="flex-1 content">
                                    <h6 class="fw-normal mb-0">Phone</h6>
                                    <a href="tel:+152534-468-854" class="text-primary small">+152 534-468-854</a>
                                </div>
                            </div>
                            
                            <div class="d-flex contact-detail align-items-center mt-3">
                                <div class="icon">
                                    <i class="ri-map-pin-line fs-5 me-2"></i>
                                </div>
                                <div class="flex-1 content">
                                    <h6 class="fw-normal mb-0">Location</h6>
                                    <a href="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d39206.002432144705!2d-95.4973981212445!3d29.709510002925988!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x8640c16de81f3ca5%3A0xf43e0b60ae539ac9!2sGerald+D.+Hines+Waterwall+Park!5e0!3m2!1sen!2sin!4v1566305861440!5m2!1sen!2sin" data-type="iframe" class="video-play-icon text-primary small lightbox">View on Google map</a>
                                </div>
                            </div>
                            <ul class="list-unstyled social-icon foot-social-icon mb-0 mt-4">
                                <li class="list-inline-item"><a href="javascript:void(0)" class="btn btn-icon btn-sm btn-soft-primary rounded"><i class="ri-facebook-circle-line fs-6"></i></a></li>
                                <li class="list-inline-item"><a href="javascript:void(0)" class="btn btn-icon btn-sm btn-soft-primary rounded"><i class="ri-instagram-line fs-6"></i></a></li>
                                <li class="list-inline-item"><a href="javascript:void(0)" class="btn btn-icon btn-sm btn-soft-primary rounded"><i class="ri-twitter-x-line fs-6"></i></a></li>
                                <li class="list-inline-item"><a href="javascript:void(0)" class="btn btn-icon btn-sm btn-soft-primary rounded"><i class="ri-github-line fs-6"></i></a></li>
                                <li class="list-inline-item"><a href="javascript:void(0)" class="btn btn-icon btn-sm btn-soft-primary rounded"><i class="ri-dribbble-line fs-6"></i></a></li>
                                <li class="list-inline-item"><a href="javascript:void(0)" class="btn btn-icon btn-sm btn-soft-primary rounded"><i class="ri-behance-line fs-6"></i></a></li>
                            </ul><!--end icon-->
                        </div>
                    </div><!--end col-->
                </div><!--end row-->
            </div><!--end container-->
        </section><!--end section-->
        <!-- End Hero -->


</asp:Content>


