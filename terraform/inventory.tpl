[webservers]
%{ for ip in websrv ~}
${ip}
%{ endfor ~}

[loadbalancer]
%{ for ip in proxys ~}
${ip}
%{ endfor ~}
