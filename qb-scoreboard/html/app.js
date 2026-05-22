window.addEventListener('message', function(event) {
    let data = event.data;

    if (data.action === "close") {
        document.getElementById('scoreboard-container').style.display = 'none';
        return;
    }

    if (data.action === "open") {
        document.getElementById('scoreboard-container').style.display = 'block';
        document.getElementById('player-count').innerText = data.players + "/" + data.maxPlayers;
        document.getElementById('player-ping').innerText = data.ping;
        document.getElementById('player-id').innerText = data.id;

        // 1. Process Job Status Indicators
        for (const [job, count] of Object.entries(data.jobs)) {
    let element = document.getElementById('count-' + job);
    if (element) {
        if (count >= 1) {
            element.innerText = count + " Active";
            element.classList.remove('offline');
        } else {
            element.innerText = "0 Active";
            element.classList.add('offline');
        }
    }
}

        // 2. Clear out old players grid and rebuild dynamically
        const gridList = document.getElementById('player-grid-list');
gridList.innerHTML = ''; 

if (data.playersList && Array.isArray(data.playersList)) {
    data.playersList.forEach(function(player) {
        let playerDiv = document.createElement('div');
        playerDiv.className = 'player-row';
        playerDiv.innerHTML = `
            <div>
                <span class="p-id">ID: ${player.id}</span>
                <span class="p-name">${player.name}</span>
            </div>
            <span class="p-ping">${player.ping}ms</span>
        `;
        gridList.appendChild(playerDiv);
    });
} else {
    gridList.innerHTML = '<div class="player-row"><span class="p-name">Loading citizens...</span></div>';
}
    }
});

window.addEventListener('keydown', function(event) {
    if (event.key === "Escape") {
        document.getElementById('scoreboard-container').style.display = 'none';
        fetch(`https://${GetParentResourceName()}/closeScoreboard`, {
            method: 'POST',
            headers: { 'Content-Type': 'application/json' },
            body: JSON.stringify({})
        });
    }
});
