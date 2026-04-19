import consumer from "./consumer";

const userId = document.body.dataset.userId;

if (userId) {
  consumer.subscriptions.create(
      { channel: "ProviderApprovalChannel", user_id: userId },
      {
        connected() {
          console.log("Provider ApprovalChannel connected");
        },

        disconnected() {
          console.log("Provider ApprovalChannel disconnected");
        },

        received(data) {
          if (data.message) {
            showToast(data.message);
          }
        }
      }
  );
}

function showToast(message) {
  const toast = document.createElement("div");
  toast.innerText = message;
  toast.style.position = "fixed";
  toast.style.bottom = "20px";
  toast.style.right = "20px";
  toast.style.background = "#28a745";
  toast.style.color = "#fff";
  toast.style.padding = "12px 20px";
  toast.style.borderRadius = "6px";
  toast.style.boxShadow = "0 0 10px rgba(0,0,0,0.3)";
  toast.style.zIndex = 100000;

  document.body.appendChild(toast);

  setTimeout(() => {
    toast.remove();
  }, 5000);
}
