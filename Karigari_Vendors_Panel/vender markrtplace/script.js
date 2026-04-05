/**
 * Artisan AI - Marketplace Logic
 */

function openVendor(vendorName) {
    // Filhal hum alert dikha rahe hain, baad mein ise profile page se connect karenge
    alert("Opening the digital studio of: " + vendorName);
    
    // Future integration:
    // window.location.href = `profile.html?vendor=${vendorName.replace(/\s+/g, '-')}`;
}

// Region Filter ki functionality (Optional addition)
document.querySelectorAll('.filter-chip').forEach(chip => {
    chip.addEventListener('click', function() {
        document.querySelector('.filter-chip.active').classList.remove('active');
        this.classList.add('active');
        console.log("Filtering by: " + this.innerText);
    });
});