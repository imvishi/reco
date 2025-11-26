# 🧠 Course Recommendation System

A dedicated service for providing personalized course recommendations to users, designed to be integrated with the main LMS platform.

---

### ✨ Functionality

The core functionality is exposed via a single, highly-focused API endpoint:

* **Next Course Recommendation:** Based on a user's ID, the system analyzes their learning history to determine the single, **most relevant course** the user should take next.

---

### 🛠️ Technology Stack

* **Containerization:** **Docker**
* **Language:** Ruby

---

### 🚀 Getting Started (Using Docker)

This service should be run on the same shared network as the LMS to allow seamless data access and inter-service communication.

1.  **Clone the repository:**
    ```bash
    git clone git@github.com:imvishi/reco.git
    cd reco
    ```
2.  **Prerequisite:** Ensure the **`lms_shared_network`** has been created (from the LMS setup).
    ```bash
    docker network create lms_shared_network
    ```
3.  **Build and Run the Container:**
    ```bash
    docker compose up --build
    ```
4.  **Access the Service:**
    The recommendation API should now be running at `http://localhost:3001`.

---

### 💡 API Endpoint

* **Endpoint:** `/users/{user_id}/next_course`
* **Method:** `GET`
* **Response (JSON):** Returns the next best course recommendation.

