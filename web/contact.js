// A static site cannot send mail itself, so open the visitor's email app.
document.getElementById('contact-form').addEventListener('submit', function (event) {
  event.preventDefault();
  const data = new FormData(this);
  const subject = encodeURIComponent('Portfolio enquiry from ' + data.get('name'));
  const body = encodeURIComponent(data.get('message') + '\n\n' + data.get('name') + '\n' + data.get('email'));
  window.location.href = 'mailto:' + this.dataset.email + '?subject=' + subject + '&body=' + body;
});