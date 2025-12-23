class Address < ApplicationRecord
  def self.ransackable_attributes(auth_object = nil)
    %w[line_one line_two city state zip]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end
