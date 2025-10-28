#!/bin/bash

echo "========================================"
echo "      Placing an  Order                 "
echo "========================================"
echo 

while true; do
  # Ask basic info
  read -p "Name: " name

  # Age validation: must be digits and >= 0
  while true; do
    read -p "Age: " age
    if [[ $age =~ ^[0-9]+$ ]] && [ "$age" -ge 0 ]; then
      break
    fi
    echo "Please enter a valid non-negative number for age."
  done

   # Age-based greeting using if/elif/else
  if [ "$age" -lt 13 ]; then
    echo "Hi $name - you're a child."
  elif [ "$age" -lt 18 ]; then
    echo "Hi $name — you're a teen."
  elif [ "$age" -lt 65 ]; then
    echo "Hi $name — you're an adult."
  else
    echo "Hi $name — you're a senior."
  fi

  read -p "City: " city
  echo

  
  echo "From: $city"
  echo

  # Simple menu
  echo "Menu: 1) View items  2) Quick order  3) Exit"
  read -p "Choose 1-3: " choice
  case "$choice" in
    1)
      echo "Items: Coffee, Sandwich, Cake"
      ;;
    2)
      echo "Placing order..."
      echo "Started at: $(date +"%Y-%m-%d %H:%M:%S")"
      sleep 3
      echo "Almost done..."
      sleep 3
      echo "Completed at: $(date +"%Y-%m-%d %H:%M:%S")"
      echo "Thanks for ordering, $name!"
      ;;
    3)
      echo
      echo "Goodbye, $name — enjoy your day in $city!"
      exit 0
      ;;
    *)
      echo "Invalid choice — please pick 1, 2 or 3."
      ;;
  esac

  echo
  # Ask to repeat or exit
  read -p "Start over with new info? (y/n): " again
  case "$again" in
    [Yy]*) echo; continue ;;
    *) echo "Bye, $name!"; exit 0 ;;
  esac
done
       
