# ClinicBook | University of Hail

SENG 361 Software as a Service assignment. Patients book appointments with physicians at the university health clinic. A free slot is booked from the physician's page with AJAX (fetch), without reloading the page.

- Noura Zamil Alsabhan, ID 202204870
- Tithkar Suliman Alyahya, ID 202206075

## Setup

Requires Ruby 3.1 or newer.

```
gem install bundler
bundle install
bundle exec rails db:migrate
bundle exec rails db:seed
bundle exec rails server
```

Then open http://localhost:3000.

## Who drove which part (pair programming)

| Part | Driver | Navigator |
|------|--------|-----------|
| B: migrations and models (Q4) | | |
| B: validations (Q5) | | |
| B: routes (Q6) | | |
| B: AppointmentsController (Q7) | | |
| C: AJAX booking (Q8) | | |
| C: errors, loading state, accessibility (Q9) | | |
