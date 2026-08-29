#Fonction -> Date

Function Get-DateActuelle {
     $datejour = Get-Date  -Format "dd-MM-yyyy HH:mm"
	 return $datejour
}
