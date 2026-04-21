module ArticlesHelper
  def format_datetime(datetime)
    return nil if datetime.blank?
    datetime.in_time_zone("Tokyo").strftime("%B %d, %Y")
  end
end
