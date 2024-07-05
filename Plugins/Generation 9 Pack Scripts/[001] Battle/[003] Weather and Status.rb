################################################################################
# 
# New GameData::Status additions.
# 
################################################################################


#-------------------------------------------------------------------------------
# Drowsy
#-------------------------------------------------------------------------------
# Neutering to get rid of with minimal invasion
#-------------------------------------------------------------------------------
# GameData::Status.register({
#  :id            => :DROWSY,
#  :name          => _INTL("Drowsy"),
#  :animation     => "Drowsy",
#  :icon_position => 10
# })

#-------------------------------------------------------------------------------
# Frostbite
#-------------------------------------------------------------------------------
# Neutering to get rid of with minimal invasion
#-------------------------------------------------------------------------------
# GameData::Status.register({
#  :id            => :FROSTBITE,
#  :name          => _INTL("Frostbite"),
#  :animation     => "Frostbite",
#  :icon_position => 11
# })

################################################################################
# 
# Battle class changes.
# 
################################################################################


class Battle
  
  #-----------------------------------------------------------------------------
  # Used to display the terrain start messages for overworld terrain.
  #-----------------------------------------------------------------------------
  def pbTerrainStartMessage
    case @field.terrain
    when :Electric then pbDisplay(_INTL("An electric current runs across the battlefield!"))
    when :Grassy   then pbDisplay(_INTL("Grass is covering the battlefield!"))
    when :Misty    then pbDisplay(_INTL("Mist swirls about the battlefield!"))
    when :Psychic  then pbDisplay(_INTL("The battlefield is weird!"))
    end
  end

end
################################################################################
# 
# Battle::Battler class changes.
# 
################################################################################


class Battle::Battler
  #-----------------------------------------------------------------------------
  # Drowsy utilities. 
  #-----------------------------------------------------------------------------
  def drowsy?
    return pbHasStatus?(:SLEEP)
  end

  def pbCanDrowse?(user, showMessages, move = nil, ignoreStatus = false)
    return pbCanInflictStatus?(:SLEEP, user, showMessages, move, ignoreStatus)
  end
  
  def pbCanDrowseSynchronize?(target)
    return pbCanSynchronizeStatus?(:SLEEP, target)
  end

  def pbDrowse(user = nil, msg = nil)
    pbInflictStatus(:SLEEP, pbSleepDuration + 1, msg, user)
  end

  def pbDrowseSelf(msg = nil, duration = -1)
    pbInflictStatus(:SLEEP, pbSleepDuration(duration) + 1, msg)
  end

  #-----------------------------------------------------------------------------
  # Frostbite utilities. 
  #-----------------------------------------------------------------------------
  def frostbite?
    return pbHasStatus?(:FROZEN)
  end

  def pbCanFrostbite?(user, showMessages, move = nil)
    return pbCanInflictStatus?(:FROZEN, user, showMessages, move)
  end

  def pbCanFrostbiteSynchronize?(target)
    return pbCanSynchronizeStatus?(:FROZEN, target)
  end

  def pbFrostbite(user = nil, msg = nil)
    pbInflictStatus(:FROZEN, 0, msg, user)
  end

end