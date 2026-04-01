<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Voting App</title>

  <!-- 🔥 FAVICON -->
  <link rel="icon" href="favicon.ico" type="image/x-icon">
</head>
<body>

<h2 id="q"></h2>
<div id="options"></div>
<p id="status"></p>

<script>

function load() {
  fetch("get_poll.php")
    .then(r => r.json())
    .then(d => {
      document.getElementById("q").innerText = d.poll.question;

      let html = "";
      let total = 0;

      d.options.forEach(o => total += parseInt(o.votes));

      d.options.forEach(o => {
        let percent = total ? (o.votes / total) * 100 : 0;

        html += `
        <div>
          <button onclick="vote(${o.id})">${o.option_text}</button>
          <div style="background:#ccc;width:200px;">
            <div style="background:green;width:${percent}%;height:10px;"></div>
          </div>
          ${o.votes} votes
        </div>`;
      });

      document.getElementById("options").innerHTML = html;

      document.getElementById("status").innerText =
      Number(d.poll.is_open) === 1 ? "🟢 OPEN" : "🔴 CLOSED";
    });
}

function vote(id) {
  fetch("vote.php?option=" + id).then(load);
}

setInterval(load, 2000);
load();

</script>

</body>
</html>