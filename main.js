// main.js - Professional Design with Dark Mode

document.addEventListener('DOMContentLoaded', () => {

    // --- ডার্ক মোড টগল ---
    const themeToggle = document.getElementById('theme-toggle');
    const currentTheme = localStorage.getItem('theme') || 'light';

    // পেজ লোড হওয়ার সময় সেভ করা থিম লোড করা
    document.documentElement.setAttribute('data-theme', currentTheme);
    if (currentTheme === 'dark') {
        themeToggle.checked = true;
    }

    // টগল বাটনে ক্লিক করলে থিম পরিবর্তন এবং লোকাল স্টোরেজে সেভ করা
    themeToggle.addEventListener('change', () => {
        const theme = themeToggle.checked ? 'dark' : 'light';
        document.documentElement.setAttribute('data-theme', theme);
        localStorage.setItem('theme', theme);
    });

    // --- লগইন/রেজিস্টার ফর্ম টগল ---
    const loginForm = document.getElementById('login-form');
    const registerForm = document.getElementById('register-form');
    const showRegisterLink = document.getElementById('show-register');
    const showLoginLink = document.getElementById('show-login');

    if (showRegisterLink) {
        showRegisterLink.addEventListener('click', (e) => {
            e.preventDefault();
            loginForm.classList.remove('active');
            registerForm.classList.add('active');
        });
    }

    if (showLoginLink) {
        showLoginLink.addEventListener('click', (e) => {
            e.preventDefault();
            registerForm.classList.remove('active');
            loginForm.classList.add('active');
        });
    }

    // --- ড্যাশবোর্ড পেজের জন্য ---
    const groupGrid = document.getElementById('group-grid');
    if (groupGrid) {
        const mockGroups = [
            { id: 1, name: 'বন্ধুদের ট্রিপ ফান্ড', monthlyAmount: 2000, totalSavings: 12000, icon: 'fa-plane' },
            { id: 2, name: 'বাড়ি ভাড়া সঞ্চয়', monthlyAmount: 5000, totalSavings: 35000, icon: 'fa-home' },
            { id: 3, name: 'ঈদ বোনাস ফান্ড', monthlyAmount: 1500, totalSavings: 4500, icon: 'fa-gift' }
        ];

        groupGrid.innerHTML = '';
        mockGroups.forEach((group, index) => {
            const groupCard = document.createElement('div');
            groupCard.className = 'group-card fade-in';
            groupCard.style.animationDelay = `${index * 0.1}s`; // স্ট্যাগারড অ্যানিমেশন
            groupCard.innerHTML = `
                <h3><i class="fas ${group.icon}"></i> ${group.name}</h3>
                <p>মাসিক জমা: <strong>৳${group.monthlyAmount.toLocaleString('bn-BD')}</strong></p>
                <p>মোট সঞ্চয়: <strong>৳${group.totalSavings.toLocaleString('bn-BD')}</strong></p>
                <a href="group-details.html?group_id=${group.id}">বিস্তারিত দেখুন &rarr;</a>
            `;
            groupGrid.appendChild(groupCard);
        });
    }

    // --- গ্রুপ ডিটেইলস পেজের জন্য ---
    const contributionChartCtx = document.getElementById('contributionChart');
    const membersList = document.getElementById('members-list');

    if (contributionChartCtx && membersList) {
        const mockMemberData = {
            labels: ['রহিম', 'করিম', 'সালমান', 'জাকির', 'সাকিব', 'মোস্তফা'],
            contributions: [2000, 2000, 2000, 2000, 0, 2000],
            status: ['paid', 'paid', 'paid', 'paid', 'unpaid', 'paid']
        };

        // গ্রাফ তৈরি করা (Chart.js ব্যবহার করে)
        new Chart(contributionChartCtx, {
            type: 'bar',
            data: {
                labels: mockMemberData.labels,
                datasets: [{
                    label: 'এই মাসে জমা দিয়েছে (৳)',
                    data: mockMemberData.contributions,
                    backgroundColor: 'rgba(91, 33, 182, 0.6)',
                    borderColor: 'rgba(91, 33, 182, 1)',
                    borderWidth: 1,
                    borderRadius: 5
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            callback: function(value) {
                                return '৳' + value.toLocaleString('bn-BD');
                            }
                        }
                    }
                },
                plugins: {
                    legend: {
                        display: false
                    },
                    tooltip: {
                        callbacks: {
                            label: function(context) {
                                let label = context.dataset.label || '';
                                if (label) {
                                    label += ': ';
                                }
                                if (context.parsed.y !== null) {
                                    label += '৳' + context.parsed.y.toLocaleString('bn-BD');
                                }
                                return label;
                            }
                        }
                    }
                }
            }
        });

        // সদস্যদের লিস্ট তৈরি করা
        membersList.innerHTML = '';
        mockMemberData.labels.forEach((name, index) => {
            const memberItem = document.createElement('div');
            memberItem.className = 'member-item fade-in';
            memberItem.style.animationDelay = `${index * 0.1}s`;
            
            const statusClass = mockMemberData.status[index] === 'paid' ? 'status-paid' : 'status-unpaid';
            const statusText = mockMemberData.status[index] === 'paid' ? 'জমা দিয়েছে' : 'বাকি';
            
            memberItem.innerHTML = `
                <div class="member-info">
                    <div class="member-avatar">${name.charAt(0)}</div>
                    <span class="member-name">${name}</span>
                </div>
                <span class="payment-status ${statusClass}">${statusText}</span>
            `;
            membersList.appendChild(memberItem);
        });
    }
});