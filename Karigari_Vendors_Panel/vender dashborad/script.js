// 1. Navigation
function showView(viewId, btn) {
    document.querySelectorAll('.view-section').forEach(s => s.classList.remove('active'));
    document.querySelectorAll('.nav-btn').forEach(b => b.classList.remove('active'));
    document.getElementById(viewId).classList.add('active');
    btn.classList.add('active');
}

// 2. Profile Update
function saveProfileChanges() {
    const newName = document.getElementById('shop-name-input').value;
    if (!newName) return alert("Please enter a name.");
    
    document.getElementById('display-name').innerText = newName;
    document.getElementById('welcome-name').innerText = newName.split(' ')[0];
    
    const avatarUrl = `https://ui-avatars.com/api/?name=${newName.replace(/\s+/g, '+')}&background=ABC270&color=473C33`;
    document.getElementById('header-avatar').src = avatarUrl;
    document.getElementById('profile-preview').src = avatarUrl;
    
    alert("Profile saved successfully!");
    showView('overview', document.querySelector('.nav-btn'));
}

// 3. Order Status Update
function updateStatus(btn) {
    const status = btn.closest('tr').querySelector('.status-pill');
    if (confirm("Mark order as completed?")) {
        status.innerText = "Completed";
        status.className = "status-pill completed";
        btn.innerText = "Details";
        btn.style.background = "#eee";
    }
}

// 4. Withdrawal
function handleWithdrawal() {
    if (confirm("Withdraw Rs. 32,850 to your bank?")) {
        alert("Withdrawal request sent!");
    }
}