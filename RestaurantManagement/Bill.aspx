<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Bill.aspx.cs" Inherits="RestaurantManagement.Bill" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Bill & Payment - Restaurant Management</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px 0;
        }

        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .bill-container {
            background: white;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            overflow: hidden;
            margin-bottom: 30px;
        }

        .bill-header {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 30px;
            text-align: center;
        }

        .bill-header h1 {
            font-size: 2.5rem;
            margin-bottom: 10px;
        }

        .order-info {
            display: flex;
            justify-content: space-between;
            margin-top: 15px;
            font-size: 1.1rem;
        }

        .bill-content {
            padding: 30px;
        }

        .order-summary h2 {
            color: #333;
            margin-bottom: 20px;
            font-size: 1.8rem;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }

        .order-items {
            margin-bottom: 30px;
        }

        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
            border-bottom: 1px solid #eee;
        }

        .item-details {
            flex: 1;
        }

        .item-name {
            font-weight: bold;
            color: #333;
            font-size: 1.1rem;
        }

        .item-price {
            color: #666;
            font-size: 0.9rem;
        }

        .item-quantity {
            background: #f8f9fa;
            padding: 5px 15px;
            border-radius: 20px;
            font-weight: bold;
            color: #333;
            margin: 0 20px;
        }

        .item-total {
            font-weight: bold;
            color: #e74c3c;
            font-size: 1.1rem;
        }

        .bill-summary {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            font-size: 1.1rem;
        }

        .summary-row.total {
            border-top: 2px solid #ddd;
            padding-top: 15px;
            margin-top: 15px;
            font-weight: bold;
            font-size: 1.3rem;
            color: #27ae60;
        }

        .payment-section {
            margin-top: 30px;
        }

        .payment-section h2 {
            color: #333;
            margin-bottom: 20px;
            font-size: 1.8rem;
            border-bottom: 2px solid #eee;
            padding-bottom: 10px;
        }

        .payment-methods {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .payment-method {
            border: 2px solid #e0e0e0;
            border-radius: 15px;
            padding: 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
        }

        .payment-method:hover {
            border-color: #667eea;
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
        }

        .payment-method.selected {
            border-color: #27ae60;
            background: #f8fff8;
        }

        .payment-method input[type="radio"] {
            position: absolute;
            opacity: 0;
            pointer-events: none;
        }

        .payment-icon {
            font-size: 3rem;
            margin-bottom: 15px;
            color: #667eea;
        }

        .payment-method.selected .payment-icon {
            color: #27ae60;
        }

        .payment-name {
            font-weight: bold;
            color: #333;
            font-size: 1.1rem;
        }

        .payment-description {
            color: #666;
            font-size: 0.9rem;
            margin-top: 5px;
        }

        .action-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            margin-top: 30px;
        }

        .btn {
            padding: 15px 30px;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .btn-back {
            background: #95a5a6;
            color: white;
        }

        .btn-back:hover {
            background: #7f8c8d;
            transform: translateY(-2px);
        }

        .btn-pay {
            background: linear-gradient(45deg, #27ae60, #2ecc71);
            color: white;
        }

        .btn-pay:hover {
            background: linear-gradient(45deg, #2ecc71, #27ae60);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(39, 174, 96, 0.3);
        }

        .btn-pay:disabled {
            background: #bdc3c7;
            cursor: not-allowed;
            transform: none;
        }

        .empty-cart {
            text-align: center;
            padding: 50px;
            color: #666;
        }

        .empty-cart i {
            font-size: 4rem;
            margin-bottom: 20px;
            color: #bdc3c7;
        }

        .payment-overlay, .processing-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.8);
            display: none;
            justify-content: center;
            align-items: center;
            z-index: 3000;
        }

        .payment-popup {
            background: white;
            border-radius: 20px;
            max-width: 500px;
            width: 90%;
            max-height: 90vh;
            overflow-y: auto;
            box-shadow: 0 25px 50px rgba(0,0,0,0.3);
        }

        .payment-popup-header {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 20px;
            border-radius: 20px 20px 0 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .payment-popup-header h2 {
            margin: 0;
            font-size: 1.5rem;
        }

        .close-btn {
            background: none;
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
            padding: 5px;
            border-radius: 50%;
            transition: background 0.3s;
        }

        .close-btn:hover {
            background: rgba(255,255,255,0.2);
        }

        .payment-popup-content {
            padding: 30px;
        }

        .payment-form h3 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }

        .payment-amount {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 10px;
            text-align: center;
            font-size: 1.3rem;
            font-weight: bold;
            color: #27ae60;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-row {
            display: flex;
            gap: 15px;
        }

        .form-row .form-group {
            flex: 1;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }

        .payment-input {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }

        .payment-input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .upi-options, .wallet-options {
            display: grid;
            gap: 15px;
            margin-bottom: 20px;
        }

        .upi-option {
            display: flex;
            align-items: center;
            padding: 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .upi-option:hover {
            border-color: #667eea;
            background: #f8f9fa;
        }

        .upi-option.selected {
            border-color: #27ae60;
            background: #f8fff8;
        }

        .upi-option input[type="radio"] {
            margin-right: 10px;
        }

        .upi-option label {
            display: flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
            font-weight: 600;
        }

        .wallet-options {
            grid-template-columns: repeat(auto-fit, minmax(100px, 1fr));
        }

        .wallet-option {
            text-align: center;
            padding: 20px 10px;
            border: 2px solid #e0e0e0;
            border-radius: 15px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .wallet-option:hover {
            border-color: #667eea;
            transform: translateY(-5px);
        }

        .wallet-option.selected {
            border-color: #27ae60;
            background: #f8fff8;
        }

        .wallet-icon {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 10px;
            font-size: 1.5rem;
            color: white;
        }

        .wallet-icon.paytm { background: #00baf2; }
        .wallet-icon.phonepe { background: #5f259f; }
        .wallet-icon.googlepay { background: #4285f4; }
        .wallet-icon.amazonpay { background: #ff9900; }

        .qr-code {
            text-align: center;
            padding: 30px;
            border: 2px dashed #ddd;
            border-radius: 15px;
            background: #f9f9f9;
        }

        .qr-placeholder {
            color: #666;
        }

        .qr-placeholder i {
            font-size: 4rem;
            margin-bottom: 15px;
            color: #bbb;
        }

        .payment-actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }

        .btn-cancel {
            padding: 12px 25px;
            background: #95a5a6;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1rem;
            transition: background 0.3s;
        }

        .btn-cancel:hover {
            background: #7f8c8d;
        }

        .btn-process-payment {
            padding: 12px 25px;
            background: linear-gradient(45deg, #27ae60, #2ecc71);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: bold;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s;
        }

        .btn-process-payment:hover {
            background: linear-gradient(45deg, #2ecc71, #27ae60);
            transform: translateY(-2px);
        }

        .processing-content {
            text-align: center;
            color: white;
        }

        .spinner {
            width: 50px;
            height: 50px;
            border: 5px solid rgba(255,255,255,0.3);
            border-top: 5px solid white;
            border-radius: 50%;
            animation: spin 1s linear infinite;
            margin: 0 auto 20px;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }

        .success-content {
            background: white;
            padding: 40px;
            border-radius: 20px;
            text-align: center;
            max-width: 400px;
            margin: 20px;
        }

        .success-icon {
            font-size: 4rem;
            color: #27ae60;
            margin-bottom: 20px;
        }

        @media (max-width: 768px) {
            .container {
                padding: 0 10px;
            }
            
            .bill-header {
                padding: 20px;
            }
            
            .bill-header h1 {
                font-size: 2rem;
            }
            
            .order-info {
                flex-direction: column;
                gap: 10px;
            }
            
            .payment-methods {
                grid-template-columns: 1fr;
            }
            
            .action-buttons {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Include Navbar -->
        <iframe src="Navbar.aspx" 
                style="width:100%; height:60px; border:none; 
                       position:sticky; top:0; z-index:1000;" 
                scrolling="no"></iframe>
        
        <div class="container">
            <div class="bill-container">
                <div class="bill-header">
                    <h1><i class="fas fa-receipt"></i> Order Bill</h1>
                    <div class="order-info">
                        <span><i class="fas fa-hashtag"></i> Order ID: <asp:Label ID="lblOrderId" runat="server"></asp:Label></span>
                        <span><i class="fas fa-calendar"></i> <asp:Label ID="lblOrderDate" runat="server"></asp:Label></span>
                    </div>
                </div>

                <div class="bill-content">
                    <asp:Panel ID="pnlOrderSummary" runat="server">
                        <div class="order-summary">
                            <h2><i class="fas fa-list"></i> Order Summary</h2>
                            <div class="order-items">
                                <asp:Repeater ID="rptOrderItems" runat="server">
                                    <ItemTemplate>
                                        <div class="order-item">
                                            <div class="item-details">
                                                <div class="item-name"><%# Eval("Name") %></div>
                                                <div class="item-price">₹<%# Eval("Price") %> each</div>
                                            </div>
                                            <div class="item-quantity">Qty: <%# Eval("Quantity") %></div>
                                            <div class="item-total">₹<%# Eval("Total") %></div>
                                        </div>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </div>

                            <div class="bill-summary">
                                <div class="summary-row">
                                    <span>Subtotal:</span>
                                    <span>₹<asp:Label ID="lblSubtotal" runat="server"></asp:Label></span>
                                </div>
                                <div class="summary-row">
                                    <span>Tax (18% GST):</span>
                                    <span>₹<asp:Label ID="lblTax" runat="server"></asp:Label></span>
                                </div>
                                <div class="summary-row">
                                    <span>Delivery Charges:</span>
                                    <span>₹<asp:Label ID="lblDelivery" runat="server"></asp:Label></span>
                                </div>
                                <div class="summary-row total">
                                    <span>Total Amount:</span>
                                    <span>₹<asp:Label ID="lblTotal" runat="server"></asp:Label></span>
                                </div>
                            </div>
                        </div>

                        <div class="payment-section">
                            <h2><i class="fas fa-credit-card"></i> Select Payment Method</h2>
                            <div class="payment-methods">
                                <div class="payment-method" onclick="selectPayment(this, 'cash')">
                                    <asp:RadioButton ID="rbCash" runat="server" GroupName="PaymentMethod" Value="cash" />
                                    <div class="payment-icon">
                                        <i class="fas fa-money-bill-wave"></i>
                                    </div>
                                    <div class="payment-name">Cash on Delivery</div>
                                    <div class="payment-description">Pay when your order arrives</div>
                                </div>

                                <div class="payment-method" onclick="selectPayment(this, 'card')">
                                    <asp:RadioButton ID="rbCard" runat="server" GroupName="PaymentMethod" Value="card" />
                                    <div class="payment-icon">
                                        <i class="fas fa-credit-card"></i>
                                    </div>
                                    <div class="payment-name">Credit/Debit Card</div>
                                    <div class="payment-description">Secure online payment</div>
                                </div>

                                <div class="payment-method" onclick="selectPayment(this, 'upi')">
                                    <asp:RadioButton ID="rbUPI" runat="server" GroupName="PaymentMethod" Value="upi" />
                                    <div class="payment-icon">
                                        <i class="fas fa-mobile-alt"></i>
                                    </div>
                                    <div class="payment-name">UPI Payment</div>
                                    <div class="payment-description">Pay using UPI apps</div>
                                </div>

                                <div class="payment-method" onclick="selectPayment(this, 'wallet')">
                                    <asp:RadioButton ID="rbWallet" runat="server" GroupName="PaymentMethod" Value="wallet" />
                                    <div class="payment-icon">
                                        <i class="fas fa-wallet"></i>
                                    </div>
                                    <div class="payment-name">Digital Wallet</div>
                                    <div class="payment-description">Paytm, PhonePe, etc.</div>
                                </div>
                            </div>
                        </div>

                        <div class="action-buttons">
                            <a href="Order.aspx" class="btn btn-back">
                                <i class="fas fa-arrow-left"></i> Back to Menu
                            </a>
                            <asp:Button ID="btnConfirmPayment" runat="server" 
                                       Text="Confirm & Pay" 
                                       CssClass="btn btn-pay" 
                                       OnClick="btnConfirmPayment_Click"
                                       OnClientClick="return validatePayment();" />
                        </div>
                    </asp:Panel>

                    <asp:Panel ID="pnlEmptyCart" runat="server" Visible="false">
                        <div class="empty-cart">
                            <i class="fas fa-shopping-cart"></i>
                            <h2>No items in your order</h2>
                            <p>Please go back to the menu and add some delicious items to your cart.</p>
                            <br>
                            <a href="Order.aspx" class="btn btn-back">
                                <i class="fas fa-arrow-left"></i> Back to Menu
                            </a>
                        </div>
                    </asp:Panel>
                </div>
            </div>
        </div>

        <!-- Payment Processing Overlay for Online Payments -->
        <div class="payment-overlay" id="paymentOverlay">
            <div class="payment-popup">
                <div class="payment-popup-header">
                    <h2><i class="fas fa-credit-card"></i> Complete Payment</h2>
                    <button type="button" class="close-btn" onclick="closePaymentPopup()">
                        <i class="fas fa-times"></i>
                    </button>
                </div>
                
                <div class="payment-popup-content">
                    <!-- Card Payment Form -->
                    <div id="cardPaymentForm" class="payment-form" style="display: none;">
                        <h3><i class="fas fa-credit-card"></i> Card Payment</h3>
                        <div class="payment-amount">
                            Amount: ₹<asp:Label ID="lblPaymentAmount" runat="server"></asp:Label>
                        </div>
                        
                        <div class="form-group">
                            <label>Card Number</label>
                            <input type="text" id="cardNumber" placeholder="1234 5678 9012 3456" maxlength="19" 
                                   onkeyup="formatCardNumber(this)" class="payment-input">
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label>Expiry Date</label>
                                <input type="text" id="expiryDate" placeholder="MM/YY" maxlength="5" 
                                       onkeyup="formatExpiry(this)" class="payment-input">
                            </div>
                            <div class="form-group">
                                <label>CVV</label>
                                <input type="password" id="cvv" placeholder="123" maxlength="3" class="payment-input">
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label>Cardholder Name</label>
                            <input type="text" id="cardholderName" placeholder="John Doe" class="payment-input">
                        </div>
                    </div>
                    
                    <!-- UPI Payment Form -->
                    <div id="upiPaymentForm" class="payment-form" style="display: none;">
                        <h3><i class="fas fa-mobile-alt"></i> UPI Payment</h3>
                        <div class="payment-amount">
                            Amount: ₹<asp:Label ID="lblUPIAmount" runat="server"></asp:Label>
                        </div>
                        
                        <div class="upi-options">
                            <div class="upi-option" onclick="selectUPIMethod('upi-id')">
                                <input type="radio" name="upiMethod" value="upi-id" id="upiId">
                                <label for="upiId">
                                    <i class="fas fa-at"></i> Enter UPI ID
                                </label>
                            </div>
                            <div class="upi-option" onclick="selectUPIMethod('qr-code')">
                                <input type="radio" name="upiMethod" value="qr-code" id="upiQR">
                                <label for="upiQR">
                                    <i class="fas fa-qrcode"></i> Scan QR Code
                                </label>
                            </div>
                        </div>
                        
                        <div id="upiIdInput" style="display: none;">
                            <div class="form-group">
                                <label>UPI ID</label>
                                <input type="text" id="upiIdField" placeholder="yourname@paytm" class="payment-input">
                            </div>
                        </div>
                        
                        <div id="qrCodeSection" style="display: none;">
                            <div class="qr-code">
                                <div class="qr-placeholder">
                                    <i class="fas fa-qrcode"></i>
                                    <p>Scan this QR code with your UPI app</p>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Wallet Payment Form -->
                    <div id="walletPaymentForm" class="payment-form" style="display: none;">
                        <h3><i class="fas fa-wallet"></i> Wallet Payment</h3>
                        <div class="payment-amount">
                            Amount: ₹<asp:Label ID="lblWalletAmount" runat="server"></asp:Label>
                        </div>
                        
                        <div class="wallet-options">
                            <div class="wallet-option" onclick="selectWallet('paytm')">
                                <div class="wallet-icon paytm"><i class="fas fa-mobile-alt"></i></div>
                                <span>Paytm</span>
                            </div>
                            <div class="wallet-option" onclick="selectWallet('phonepe')">
                                <div class="wallet-icon phonepe"><i class="fas fa-phone"></i></div>
                                <span>PhonePe</span>
                            </div>
                            <div class="wallet-option" onclick="selectWallet('googlepay')">
                                <div class="wallet-icon googlepay"><i class="fab fa-google-pay"></i></div>
                                <span>Google Pay</span>
                            </div>
                            <div class="wallet-option" onclick="selectWallet('amazonpay')">
                                <div class="wallet-icon amazonpay"><i class="fab fa-amazon-pay"></i></div>
                                <span>Amazon Pay</span>
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label>Mobile Number</label>
                            <input type="tel" id="walletMobile" placeholder="Enter mobile number" class="payment-input">
                        </div>
                    </div>
                    
                    <div class="payment-actions">
                        <button type="button" class="btn-cancel" onclick="closePaymentPopup()">Cancel</button>
                        <button type="button" class="btn-process-payment" onclick="processOnlinePayment()">
                            <i class="fas fa-lock"></i> Pay Now
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Success Overlay -->
        <div class="success-overlay" id="successOverlay">
            <div class="success-content">
                <div class="success-icon">
                    <i class="fas fa-check-circle"></i>
                </div>
                <h2>🎉 Order Confirmed!</h2>
                <p>Your order has been successfully placed and confirmed.</p>
                
                <div class="order-details-box">
                    <p><strong><i class="fas fa-hashtag"></i> Order ID:</strong> <asp:Label ID="lblConfirmOrderId" runat="server"></asp:Label></p>
                    <div id="deliveryInfo">
                        <p><strong><i class="fas fa-clock"></i> Estimated Delivery:</strong> 30-45 minutes</p>
                    </div>
                    <div id="paymentInfo">
                        <p><strong><i class="fas fa-credit-card"></i> Payment Status:</strong> <span id="paymentStatus">Confirmed</span></p>
                    </div>
                </div>
                
                <p><i class="fas fa-bell"></i> You will receive a confirmation message shortly.</p>
                <p><i class="fas fa-phone"></i> Our team will contact you if needed.</p>
                
                <a href="Order.aspx" class="btn btn-back" onclick="closeSuccessPopup()">
                    <i class="fas fa-utensils"></i> Place Another Order
                </a>
                
                <div style="margin-top: 15px;">
                    <button type="button" class="btn btn-cancel" onclick="closeSuccessPopup()" style="background: #3498db; color: white;">
                        <i class="fas fa-times"></i> Close
                    </button>
                </div>
            </div>
        </div>

        <!-- Processing Overlay -->
        <div class="processing-overlay" id="processingOverlay">
            <div class="processing-content">
                <div class="spinner"></div>
                <h3>Processing Payment...</h3>
                <p>Please wait while we process your payment</p>
            </div>
        </div>

        <!-- Hidden fields -->
        <asp:HiddenField ID="hdnSelectedPayment" runat="server" />
    </form>

    <script>
        let selectedPaymentMethod = '';
        let selectedUPIMethod = '';
        let selectedWallet = '';

        function selectPayment(element, paymentType) {
            // Remove selected class from all payment methods
            document.querySelectorAll('.payment-method').forEach(method => {
                method.classList.remove('selected');
            });

            // Add selected class to clicked method
            element.classList.add('selected');

            // Update the corresponding radio button
            const radioButton = element.querySelector('input[type="radio"]');
            if (radioButton) {
                radioButton.checked = true;
            }

            // Update hidden field and store selected method
            document.getElementById('<%= hdnSelectedPayment.ClientID %>').value = paymentType;
            selectedPaymentMethod = paymentType;
        }

        function validatePayment() {
            const selectedPayment = document.getElementById('<%= hdnSelectedPayment.ClientID %>').value;
            
            if (!selectedPayment) {
                alert('Please select a payment method before proceeding.');
                return false;
            }
            
            // Handle different payment methods
            if (selectedPayment === 'cash') {
                // For cash on delivery, show immediate success
                showCashOnDeliverySuccess();
                return false; // Prevent server postback
            } else {
                // For online payments, show payment form
                showPaymentForm(selectedPayment);
                return false; // Prevent server postback
            }
        }

        function showCashOnDeliverySuccess() {
            // Set payment status
            document.getElementById('paymentStatus').textContent = 'Cash on Delivery';
            document.getElementById('deliveryInfo').innerHTML = 
                '<p><strong><i class="fas fa-truck"></i> Delivery Method:</strong> Cash on Delivery</p>' +
                '<p><strong><i class="fas fa-clock"></i> Estimated Time:</strong> 30-45 minutes</p>' +
                '<p><strong><i class="fas fa-money-bill-wave"></i> Payment:</strong> Pay the delivery person</p>';
            
            // Show success overlay with center positioning
            const successOverlay = document.getElementById('successOverlay');
            successOverlay.style.display = 'flex';
            successOverlay.style.position = 'fixed';
            successOverlay.style.top = '0';
            successOverlay.style.left = '0';
            successOverlay.style.width = '100vw';
            successOverlay.style.height = '100vh';
            successOverlay.style.justifyContent = 'center';
            successOverlay.style.alignItems = 'center';
            successOverlay.style.zIndex = '9999';
            
            // Trigger server-side order saving
            setTimeout(() => {
                __doPostBack('<%= btnConfirmPayment.UniqueID %>', 'CASH_SUCCESS');
            }, 100);
        }

        function showPaymentForm(paymentType) {
            // Hide all payment forms first
            document.querySelectorAll('.payment-form').forEach(form => {
                form.style.display = 'none';
            });

            // Update payment amounts
            const totalAmount = document.getElementById('<%= lblTotal.ClientID %>').textContent;
            document.getElementById('<%= lblPaymentAmount.ClientID %>').textContent = totalAmount;
            document.getElementById('<%= lblUPIAmount.ClientID %>').textContent = totalAmount;
            document.getElementById('<%= lblWalletAmount.ClientID %>').textContent = totalAmount;

            // Show appropriate payment form
            switch(paymentType) {
                case 'card':
                    document.getElementById('cardPaymentForm').style.display = 'block';
                    break;
                case 'upi':
                    document.getElementById('upiPaymentForm').style.display = 'block';
                    break;
                case 'wallet':
                    document.getElementById('walletPaymentForm').style.display = 'block';
                    break;
            }

            // Show payment overlay
            document.getElementById('paymentOverlay').style.display = 'flex';
        }

        function closePaymentPopup() {
            document.getElementById('paymentOverlay').style.display = 'none';
        }

        function selectUPIMethod(method) {
            // Clear previous selections
            document.querySelectorAll('.upi-option').forEach(option => {
                option.classList.remove('selected');
            });

            // Select current method
            event.currentTarget.classList.add('selected');
            selectedUPIMethod = method;

            // Show/hide relevant inputs
            document.getElementById('upiIdInput').style.display = method === 'upi-id' ? 'block' : 'none';
            document.getElementById('qrCodeSection').style.display = method === 'qr-code' ? 'block' : 'none';
        }

        function selectWallet(walletType) {
            // Clear previous selections
            document.querySelectorAll('.wallet-option').forEach(option => {
                option.classList.remove('selected');
            });

            // Select current wallet
            event.currentTarget.classList.add('selected');
            selectedWallet = walletType;
        }

        function processOnlinePayment() {
            // Validate payment form based on selected method
            if (!validatePaymentForm()) {
                return;
            }

            // Show processing overlay
            document.getElementById('processingOverlay').style.display = 'flex';
            document.getElementById('paymentOverlay').style.display = 'none';

            // Simulate payment processing
            setTimeout(() => {
                simulatePaymentResult();
            }, 3000); // 3 second processing time
        }

        function validatePaymentForm() {
            switch(selectedPaymentMethod) {
                case 'card':
                    return validateCardForm();
                case 'upi':
                    return validateUPIForm();
                case 'wallet':
                    return validateWalletForm();
                default:
                    return false;
            }
        }

        function validateCardForm() {
            const cardNumber = document.getElementById('cardNumber').value.replace(/\s/g, '');
            const expiryDate = document.getElementById('expiryDate').value;
            const cvv = document.getElementById('cvv').value;
            const cardholderName = document.getElementById('cardholderName').value;

            if (cardNumber.length !== 16) {
                alert('Please enter a valid 16-digit card number');
                return false;
            }
            if (expiryDate.length !== 5) {
                alert('Please enter a valid expiry date (MM/YY)');
                return false;
            }
            if (cvv.length !== 3) {
                alert('Please enter a valid 3-digit CVV');
                return false;
            }
            if (!cardholderName.trim()) {
                alert('Please enter cardholder name');
                return false;
            }
            return true;
        }

        function validateUPIForm() {
            if (selectedUPIMethod === 'upi-id') {
                const upiId = document.getElementById('upiIdField').value;
                if (!upiId.trim() || !upiId.includes('@')) {
                    alert('Please enter a valid UPI ID');
                    return false;
                }
            } else if (selectedUPIMethod === 'qr-code') {
                // QR code validation (simulated)
                return true;
            } else {
                alert('Please select a UPI payment method');
                return false;
            }
            return true;
        }

        function validateWalletForm() {
            if (!selectedWallet) {
                alert('Please select a wallet');
                return false;
            }
            const mobile = document.getElementById('walletMobile').value;
            if (!mobile.trim() || mobile.length !== 10) {
                alert('Please enter a valid 10-digit mobile number');
                return false;
            }
            return true;
        }

        function simulatePaymentResult() {
            // Hide processing overlay
            document.getElementById('processingOverlay').style.display = 'none';

            // Simulate payment success (90% success rate)
            const isSuccess = Math.random() > 0.1;

            if (isSuccess) {
                // Payment successful
                document.getElementById('paymentStatus').textContent = 'Payment Successful ✅';
                document.getElementById('deliveryInfo').innerHTML = 
                    '<p><strong><i class="fas fa-credit-card"></i> Payment Method:</strong> ' + getPaymentMethodName() + '</p>' +
                    '<p><strong><i class="fas fa-check-circle"></i> Payment Status:</strong> <span style="color: #27ae60;">Successfully Paid</span></p>' +
                    '<p><strong><i class="fas fa-clock"></i> Estimated Delivery:</strong> 30-45 minutes</p>';
                
                // Show success overlay with perfect centering
                const successOverlay = document.getElementById('successOverlay');
                successOverlay.style.display = 'flex';
                successOverlay.style.position = 'fixed';
                successOverlay.style.top = '0';
                successOverlay.style.left = '0';
                successOverlay.style.width = '100vw';
                successOverlay.style.height = '100vh';
                successOverlay.style.justifyContent = 'center';
                successOverlay.style.alignItems = 'center';
                successOverlay.style.zIndex = '9999';

                // Trigger server-side order saving
                setTimeout(() => {
                    __doPostBack('<%= btnConfirmPayment.UniqueID %>', 'ONLINE_SUCCESS');
                }, 100);
            } else {
                // Payment failed
                alert('Payment failed. Please try again or choose a different payment method.');
                document.getElementById('paymentOverlay').style.display = 'flex';
            }
        }

        function getPaymentMethodName() {
            switch (selectedPaymentMethod) {
                case 'card': return 'Credit/Debit Card';
                case 'upi': return 'UPI Payment';
                case 'wallet': return 'Digital Wallet (' + selectedWallet + ')';
                default: return 'Online Payment';
            }
        }

        function formatCardNumber(input) {
            // Format card number with spaces
            let value = input.value.replace(/\s/g, '').replace(/[^0-9]/gi, '');
            let formattedValue = value.match(/.{1,4}/g)?.join(' ') || value;
            if (formattedValue !== input.value) {
                input.value = formattedValue;
            }
        }

        function formatExpiry(input) {
            // Format expiry date as MM/YY
            let value = input.value.replace(/\D/g, '');
            if (value.length >= 2) {
                value = value.substring(0, 2) + '/' + value.substring(2, 4);
            }
            input.value = value;
        }

        function showSuccessMessage() {
            // Ensure the popup is perfectly centered
            const successOverlay = document.getElementById('successOverlay');
            successOverlay.style.display = 'flex';
            successOverlay.style.position = 'fixed';
            successOverlay.style.top = '0';
            successOverlay.style.left = '0';
            successOverlay.style.width = '100vw';
            successOverlay.style.height = '100vh';
            successOverlay.style.justifyContent = 'center';
            successOverlay.style.alignItems = 'center';
            successOverlay.style.zIndex = '9999';

            // Disable body scroll
            document.body.style.overflow = 'hidden';

            // Auto-close after 10 seconds (optional)
            setTimeout(() => {
                closeSuccessPopup();
            }, 10000);
        }

        function closeSuccessPopup() {
            document.getElementById('successOverlay').style.display = 'none';
            document.body.style.overflow = 'auto';
        }

        // Auto-select first payment method on load
        window.addEventListener('load', function () {
            const firstPaymentMethod = document.querySelector('.payment-method');
            if (firstPaymentMethod) {
                selectPayment(firstPaymentMethod, 'cash');
            }
        });
    </script>
</body>
</html>