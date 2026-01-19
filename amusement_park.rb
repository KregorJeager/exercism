class Attendee

  attr_reader :height, :pass_id, :name
  def initialize(name, height)
    @height = height
    @pass_id = false
    @name = name
  end

  def issue_pass!(id)
    @pass_id = id
  end

  def revoke_pass!
    @pass_id = nil
  end

  def has_pass?
    @pass_id != nil
  end

  def fits_ride?
    @height < 160
  end

  def allowed_to_ride?(max_height_allowed)
    @pass_id != nil && @height <= max_height_allowed
  end
end