// Load html2canvas dynamically if not already loaded
function loadHtml2Canvas(callback) {
  if (window.html2canvas) {
    callback();
    return;
  }

  const script = document.createElement("script");
  script.src = "https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js";
  script.onload = callback;
  document.head.appendChild(script);
}

function captureAndSendScreenshot() {
  loadHtml2Canvas(function () {
    html2canvas(document.body, { useCORS: true }).then(function (canvas) {
      var imageBase64 = canvas.toDataURL("image/png");
      window.parent.postMessage(JSON.stringify({ "type": 'screenshotResult', "imageBase64": imageBase64 }), '*');
    });
  });
}

// Listen for parent requesting a screenshot
console.log('Listening for messages from parent window...');
window.addEventListener("message", function (event) {
  if (event.data === "captureScreenshot") {
    captureAndSendScreenshot();
  }else if (event.data === "test") {
    window.parent.postMessage(JSON.stringify({ "type": 'testResult', "message": 'Test message received' }), '*');
  }
});
