

$execute unless data storage soaplib:data positions."$(UUID)"."$(dimension)" \
 run data modify storage soaplib:data positions."$(UUID)"."$(dimension)" set value {x:0, y:256, z:0, dimension:"$(dimension)"}
$function soaplib:lib/teleport/tp.macro with storage soaplib:data positions."$(UUID)"."$(dimension)"