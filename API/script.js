
const userContainer = document.getElementById("user-container");
const loadButton = document.getElementById("load-users");
const searchInput = document.getElementById("search-input");
const userCount = document.getElementById("user-count");

let allUsers = [];

async function loadUsers() {
    userContainer.innerHTML = "<p>Loading users...</p>";
    loadButton.disabled = true;

    try {
        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users"
        );

        if (!response.ok) {
            throw new Error("API request failed");
        }

        allUsers = await response.json();

        displayUsers(allUsers);

    } catch (error) {
        userContainer.innerHTML =
            "<p>Unable to load users. Please try again.</p>";

        console.error(error);

    } finally {
        loadButton.disabled = false;
    }
}

function displayUsers(users) {
    userContainer.innerHTML = "";

    userCount.textContent =
        `Showing ${users.length} of ${allUsers.length} Users`;

    if (users.length === 0) {
        userContainer.innerHTML = "<p>No User Found</p>";
        return;
    }

    users.forEach(user => {
        const card = document.createElement("div");

        card.className = "user-card";

        card.innerHTML = `
            <h3>${user.name}</h3>
            <p><strong>Username:</strong> ${user.username}</p>
            <p><strong>Email:</strong> ${user.email}</p>
            <p><strong>City:</strong> ${user.address.city}</p>
            <p><strong>Phone:</strong> ${user.phone}</p>
            <p><strong>Company:</strong> ${user.company.name}</p>
        `;

        userContainer.appendChild(card);
    });
}

loadButton.addEventListener("click", loadUsers);

searchInput.addEventListener("input", () => {
    const searchValue = searchInput.value.toLowerCase().trim();

    const filteredUsers = allUsers.filter(user =>
        user.name.toLowerCase().includes(searchValue) ||
        user.username.toLowerCase().includes(searchValue) ||
        user.email.toLowerCase().includes(searchValue)
    );

    displayUsers(filteredUsers);
});

// Automatically load users when page opens
loadUsers();

