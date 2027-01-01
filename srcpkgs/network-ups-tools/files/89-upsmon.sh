if upsmon -K > /dev/null 2>&1 ; then
  msg "Powering off the UPS..."
  upsdrvctl shutdown
fi
