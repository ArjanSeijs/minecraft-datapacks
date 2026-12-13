$data modify storage soaplib:data positions."$(UUID)"."$(dimension)" set value {}
$data modify storage soaplib:data positions."$(UUID)"."$(dimension)".x set value $(x)
$data modify storage soaplib:data positions."$(UUID)"."$(dimension)".y set value $(y)
$data modify storage soaplib:data positions."$(UUID)"."$(dimension)".z set value $(z)
$data modify storage soaplib:data positions."$(UUID)"."$(dimension)".dimension set value "$(dimension)"