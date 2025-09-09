// Login Animation JavaScript
document.addEventListener('DOMContentLoaded', function () {

    // Initialize all animations
    initButtonAnimations();
    initInputAnimations();
    initStaggeredAnimations();
    initBubbleInteractions();
    initFormValidationAnimations();

    // Button loading animation
    function initButtonAnimations() {
        const loginBtn = document.querySelector('.login-btn');
        const form = document.getElementById('form1');

        if (loginBtn && form) {
            form.addEventListener('submit', function (e) {
                // Check if page validation passes (ASP.NET validation)
                if (typeof Page_IsValid !== 'undefined' && Page_IsValid) {
                    loginBtn.classList.add('loading');
                    loginBtn.textContent = 'Signing In...';
                }
            });
        }
    }

    // Enhanced input focus animations
    function initInputAnimations() {
        const inputs = document.querySelectorAll('.form-input');

        inputs.forEach(input => {
            // Focus animations
            input.addEventListener('focus', function () {
                this.parentElement.style.transform = 'scale(1.02)';
                this.parentElement.style.transition = 'transform 0.3s ease';

                // Add ripple effect
                createRipple(this);
            });

            // Blur animations
            input.addEventListener('blur', function () {
                this.parentElement.style.transform = 'scale(1)';
            });

            // Typing animation
            input.addEventListener('input', function () {
                if (this.value.length > 0) {
                    this.classList.add('has-content');
                } else {
                    this.classList.remove('has-content');
                }
            });
        });
    }

    // Create ripple effect for inputs
    function createRipple(element) {
        const ripple = document.createElement('div');
        ripple.style.position = 'absolute';
        ripple.style.borderRadius = '50%';
        ripple.style.background = 'rgba(102, 126, 234, 0.3)';
        ripple.style.transform = 'scale(0)';
        ripple.style.animation = 'ripple 0.6s linear';
        ripple.style.pointerEvents = 'none';

        const rect = element.getBoundingClientRect();
        const size = Math.max(rect.width, rect.height);
        ripple.style.width = ripple.style.height = size + 'px';
        ripple.style.left = '50%';
        ripple.style.top = '50%';
        ripple.style.transform = 'translate(-50%, -50%) scale(0)';

        element.parentElement.style.position = 'relative';
        element.parentElement.appendChild(ripple);

        // Remove ripple after animation
        setTimeout(() => {
            if (ripple.parentNode) {
                ripple.parentNode.removeChild(ripple);
            }
        }, 600);
    }

    // Staggered entrance animations
    function initStaggeredAnimations() {
        const formElements = document.querySelectorAll('.form-group, .form-title, .form-subtitle, .signup-section');

        formElements.forEach((element, index) => {
            element.style.opacity = '0';
            element.style.transform = 'translateY(20px)';
            element.style.animation = `fadeInUp 0.6s ease forwards ${index * 0.15}s`;
        });
    }

    // Enhanced bubble interactions
    function initBubbleInteractions() {
        const bubbles = document.querySelectorAll('.bubble');
        const loginContainer = document.querySelector('.login-container');

        // Add mouse interaction to bubbles
        document.addEventListener('mousemove', function (e) {
            const mouseX = e.clientX / window.innerWidth;
            const mouseY = e.clientY / window.innerHeight;

            bubbles.forEach((bubble, index) => {
                const speed = 0.5 + (index * 0.1);
                const x = (mouseX - 0.5) * speed * 50;
                const y = (mouseY - 0.5) * speed * 50;

                bubble.style.transform += ` translate(${x}px, ${y}px)`;
            });
        });

        // Add random bubble generation
        setInterval(createRandomBubble, 3000);
    }

    // Create random bubbles
    function createRandomBubble() {
        const bubblesContainer = document.querySelector('.bubbles');
        const bubble = document.createElement('div');

        bubble.className = 'bubble';
        bubble.style.width = bubble.style.height = Math.random() * 60 + 20 + 'px';
        bubble.style.left = Math.random() * 100 + '%';
        bubble.style.animationDuration = Math.random() * 8 + 6 + 's';
        bubble.style.opacity = Math.random() * 0.5 + 0.2;

        bubblesContainer.appendChild(bubble);

        // Remove bubble after animation
        setTimeout(() => {
            if (bubble.parentNode) {
                bubble.parentNode.removeChild(bubble);
            }
        }, 15000);
    }

    // Form validation animations
    function initFormValidationAnimations() {
        // Watch for validation messages
        const observer = new MutationObserver(function (mutations) {
            mutations.forEach(function (mutation) {
                if (mutation.type === 'childList') {
                    mutation.addedNodes.forEach(function (node) {
                        if (node.nodeType === 1 && node.classList.contains('error-message')) {
                            node.style.animation = 'shake 0.5s ease-in-out';
                        }
                    });
                }
            });
        });

        // Observe form for validation message changes
        const form = document.getElementById('form1');
        if (form) {
            observer.observe(form, { childList: true, subtree: true });
        }

        // Add success animation for valid inputs
        const inputs = document.querySelectorAll('.form-input');
        inputs.forEach(input => {
            input.addEventListener('blur', function () {
                if (this.value.length > 0 && this.checkValidity()) {
                    this.style.borderColor = '#28a745';
                    this.style.boxShadow = '0 0 0 3px rgba(40, 167, 69, 0.1)';
                }
            });
        });
    }

    // Add dynamic CSS animations
    const style = document.createElement('style');
    style.textContent = `
        @keyframes fadeInUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes ripple {
            to {
                transform: translate(-50%, -50%) scale(2);
                opacity: 0;
            }
        }
        
        @keyframes shake {
            0%, 20%, 40%, 60%, 80%, 100% {
                transform: translateX(0);
            }
            10%, 30%, 50%, 70%, 90% {
                transform: translateX(-10px);
            }
        }
        
        .form-input.has-content {
            border-color: #667eea;
        }
        
        .form-input:valid:not(:placeholder-shown) {
            border-color: #28a745;
        }
        
        .form-input:invalid:not(:placeholder-shown) {
            border-color: #dc3545;
        }
        
        /* Enhanced bubble hover effects */
        .bubble:hover {
            transform: scale(1.2);
            opacity: 0.8;
            transition: all 0.3s ease;
        }
        
        /* Login container breathing animation */
        .login-container {
            animation: breathe 4s ease-in-out infinite;
        }
        
        @keyframes breathe {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.005);
            }
        }
    `;
    document.head.appendChild(style);

    // Add parallax effect to background elements
    window.addEventListener('scroll', function () {
        const scrolled = window.pageYOffset;
        const bubbles = document.querySelectorAll('.bubble');
        const particles = document.querySelectorAll('.particle');

        bubbles.forEach((bubble, index) => {
            const speed = 0.1 + (index * 0.05);
            bubble.style.transform += ` translateY(${scrolled * speed}px)`;
        });

        particles.forEach((particle, index) => {
            const speed = 0.05 + (index * 0.02);
            particle.style.transform += ` translateY(${scrolled * speed}px)`;
        });
    });

    // Initialize success popup functionality
    initSuccessPopup();

    console.log('🎨 Enhanced login animations loaded successfully!');
});

// Success Popup Functions
function initSuccessPopup() {
    // Make sure function is globally available
    window.showLoginSuccess = function () {
        createSuccessPopup();
    };

    console.log('✅ Success popup function initialized');
}

function createSuccessPopup() {
    // Create overlay
    const overlay = document.createElement('div');
    overlay.className = 'success-overlay';

    // Create popup container
    const popup = document.createElement('div');
    popup.className = 'success-popup';

    // Create popup content
    popup.innerHTML = `
        <div class="success-icon">
            <svg width="60" height="60" viewBox="0 0 24 24" fill="none">
                <circle cx="12" cy="12" r="12" fill="#28a745"/>
                <path d="M9 12l2 2 4-4" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
        </div>
        <h3 class="success-title">Login Successful!</h3>
        <p class="success-message">Welcome to Restaurant Management System</p>
        <div class="success-loading">
            <div class="loading-bar"></div>
        </div>
    `;

    // Add confetti
    const confetti = document.createElement('div');
    confetti.className = 'confetti-container';
    for (let i = 0; i < 20; i++) {
        const piece = document.createElement('div');
        piece.className = 'confetti-piece';
        piece.style.left = Math.random() * 100 + '%';
        piece.style.animationDelay = Math.random() * 2 + 's';
        piece.style.backgroundColor = ['#667eea', '#764ba2', '#28a745', '#ffc107', '#e74c3c'][Math.floor(Math.random() * 5)];
        confetti.appendChild(piece);
    }

    // Append elements
    document.body.appendChild(overlay);
    overlay.appendChild(popup);
    overlay.appendChild(confetti);

    // Trigger animations
    setTimeout(() => {
        overlay.classList.add('show');
        popup.classList.add('show');
    }, 100);

    // Auto redirect after 3 seconds
    setTimeout(() => {
        overlay.classList.add('hide');
        // Note: Redirect is now handled by C# code-behind
        setTimeout(() => {
            document.body.removeChild(overlay);
        }, 500);
    }, 3000);
}