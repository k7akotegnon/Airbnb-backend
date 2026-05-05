class Reservation < ApplicationRecord
  belongs_to :guest, class_name: "User"
  belongs_to :listing

  validates :start_date, presence: true   # validation de la date de début
  validates :end_date, presence: true     # validation de la date de fin
  validate :start_must_be_before_end_date # validation personnalisée pour vérifier que la date de début est avant la date de fin

  # Méthode d'instance pour calculer la durée de la réservation en jours
  def duration
    (end_date - start_date).to_i / 60
  end

  def start_must_be_before_end_date
    errors.add(:start_date, "must be before end date") if start_date > end_date # validation personnalisée pour vérifier que la date de début est avant la date de fin
  end
end
