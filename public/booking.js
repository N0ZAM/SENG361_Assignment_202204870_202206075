// ClinicBook: book a free slot with fetch, without reloading the page.
document.addEventListener("DOMContentLoaded", () => {
  const buttons = document.querySelectorAll("button.book");
  if (buttons.length === 0) return;

  const csrfToken = document.querySelector('meta[name="csrf-token"]').content;
  const message = document.getElementById("booking-message");
  const patientSelect = document.getElementById("patient_id");
  const appointmentRows = document.getElementById("appointments");
  const emptyRow = document.getElementById("no-appointments");

  // A real <button> already works with Enter and Space, so a click listener covers the keyboard too
  buttons.forEach((button) => {
    button.addEventListener("click", () => book(button));
  });

  async function book(button) {
    const label = button.getAttribute("aria-label");
    setLoading(button, true);
    showMessage("Booking, please wait...", "loading");

    let response;
    try {
      response = await fetch(button.dataset.url, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "X-CSRF-Token": csrfToken
        },
        body: JSON.stringify({
          appointment: {
            patient_id: patientSelect.value,
            starts_at: button.dataset.startsAt
          }
        })
      });
    } catch (error) {
      // fetch only rejects when the request never reached the server
      setLoading(button, false, label);
      showMessage("Network error: could not reach ClinicBook. Check your connection and try again.", "error");
      return;
    }

    const data = await response.json().catch(() => ({}));

    if (response.ok) {
      addRow(data.html);
      markTaken(button);
      showMessage("Appointment booked.", "success");
    } else if (response.status === 422 && data.errors) {
      const slotTaken = data.errors.some((text) => text.includes("already taken"));
      if (slotTaken) {
        markTaken(button);
        showMessage("Sorry, this slot is already taken. Please choose another time.", "error");
      } else {
        setLoading(button, false, label);
        showMessage(data.errors.join(". ") + ".", "error");
      }
    } else {
      setLoading(button, false, label);
      showMessage("Something went wrong (error " + response.status + "). Please try again.", "error");
    }
  }

  function setLoading(button, loading, label) {
    button.disabled = loading;
    button.setAttribute("aria-busy", loading ? "true" : "false");
    button.textContent = loading ? "Booking..." : "Book";
    if (!loading && label) button.setAttribute("aria-label", label);
  }

  // Replace the button with a "Booked" label once the slot is no longer free
  function markTaken(button) {
    const taken = document.createElement("span");
    taken.className = "taken";
    taken.textContent = "Booked";
    button.replaceWith(taken);
  }

  // Insert the new row (rendered by _appointment.html.erb) in time order
  function addRow(html) {
    const template = document.createElement("template");
    template.innerHTML = html.trim();
    const row = template.content.firstElementChild;

    const later = Array.from(appointmentRows.querySelectorAll("tr[data-starts-at]"))
      .find((existing) => new Date(existing.dataset.startsAt) > new Date(row.dataset.startsAt));
    appointmentRows.insertBefore(row, later || emptyRow);
    emptyRow.hidden = true;
  }

  // Message area is aria-live, so screen readers announce it; focus moves there for keyboard users
  function showMessage(text, kind) {
    message.textContent = text;
    message.className = "message " + kind;
    message.setAttribute("role", kind === "error" ? "alert" : "status");
    if (kind !== "loading") message.focus();
  }
});
