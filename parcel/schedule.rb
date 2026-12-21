module Schedule
  module_function

  # A pickup slot includes its start but excludes its finish. start <= finish.
  def available?(now, start, finish)
    now >= start && now < finish
  end

  # Earliest collection at or after now, every interval > 0 minutes from epoch.
  def collection(now, interval)
    ((now + interval - 1) / interval) * interval
  end

  # Full elapsed days since dispatch. now >= sent.
  def days_in_transit(sent, now)
    (now - sent) / 1440
  end

  # Local minute within a day (0..1439), for a signed UTC offset in minutes.
  def local_minute(now, offset)
    (now + offset) % 1440
  end

  # Next calendar weekday after day (Monday=0 ... Sunday=6), skipping weekends.
  def next_business_day(day)
    day >= 4 ? 0 : day + 1
  end

  # Minutes late, or zero when delivery isn't late.
  def delay(due, actual)
    [actual - due, 0].max
  end
end
