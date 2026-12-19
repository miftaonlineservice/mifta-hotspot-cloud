
const $ = (id) => document.getElementById(id);

// Dashboard demo interactions
function showNotice(message) {
  alert(message);
}

// Router button
const routerBtn = $("addRouterBtn");
if (routerBtn) {
  routerBtn.addEventListener("click", () => {
    showNotice("MIFTA HOTSPOT CLOUD: Router enrollment module will be connected here.");
  });
}

// Voucher button
const voucherBtn = $("createVoucherBtn");
if (voucherBtn) {
  voucherBtn.addEventListener("click", () => {
    showNotice("Voucher creation module will be connected here.");
  });
}

// Reseller button
const resellerBtn = $("addResellerBtn");
if (resellerBtn) {
  resellerBtn.addEventListener("click", () => {
    showNotice("Reseller management module will be connected here.");
  });
}

// Search input
const searchInput = $("searchInput");
if (searchInput) {
  searchInput.addEventListener("input", (event) => {
    const query = event.target.value.toLowerCase();
    document.querySelectorAll("[data-search]").forEach((item) => {
      const text = item.dataset.search.toLowerCase();
      item.style.display = text.includes(query) ? "" : "none";
    });
  });
}

// Current year
const yearElement = $("currentYear");
if (yearElement) {
  yearElement.textContent = new Date().getFullYear();
}

console.log("MIFTA HOTSPOT CLOUD Dashboard loaded.");
