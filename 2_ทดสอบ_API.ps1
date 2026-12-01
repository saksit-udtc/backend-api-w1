# Right-click > Run with PowerShell  (run 1_*.bat first and keep it open)
$B = "http://localhost:3000/api/v1/repair-requests"
function Show($name,$code){ Write-Host ("{0,-32} -> {1}" -f $name,$code) -ForegroundColor $(if($code -lt 400){'Green'}else{'Yellow'}) }
function Call($name,$url,$method='Get',$body=$null){
  try {
    if ($body) { $r = Invoke-WebRequest $url -Method $method -ContentType "application/json" -Body $body -UseBasicParsing }
    else { $r = Invoke-WebRequest $url -Method $method -UseBasicParsing }
    Show $name $r.StatusCode; return $r
  } catch { Show $name $_.Exception.Response.StatusCode.value__; return $null }
}
Call "01 GET all          (expect 200)" $B | Out-Null
$r = Call "02 POST create       (expect 201)" $B Post '{"computerId": "LAB2-PC05", "roomId": "LAB2", "reporterId": "tch001", "symptom": "\u0e08\u0e2d\u0e1f\u0e49\u0e32\u0e41\u0e25\u0e49\u0e27\u0e23\u0e35\u0e2a\u0e15\u0e32\u0e23\u0e4c\u0e17\u0e40\u0e2d\u0e07"}'
if (-not $r) { Write-Host "POST failed - stop"; Read-Host "Enter to close"; exit }
$id = ($r.Content | ConvertFrom-Json).data.requestId
Call "03 GET by id         (expect 200)" "$B/$id" | Out-Null
Call "04 PUT update status (expect 200)" "$B/$id" Put '{"status": "\u0e23\u0e2d\u0e2d\u0e30\u0e44\u0e2b\u0e25\u0e48", "resultNote": "\u0e15\u0e49\u0e2d\u0e07\u0e40\u0e1b\u0e25\u0e35\u0e48\u0e22\u0e19 RAM"}' | Out-Null
Call "05 POST invalid      (expect 400)" $B Post '{"computerId":"x"}' | Out-Null
Call "06 GET not found     (expect 404)" "$B/99999" | Out-Null
Call "07 DELETE cancel     (expect 204)" "$B/$id" Delete | Out-Null
Call "08 GET deleted       (expect 404)" "$B/$id" | Out-Null
$r2 = Call "09a POST new for 409   (expect 201)" $B Post '{"computerId": "LAB2-PC05", "roomId": "LAB2", "reporterId": "tch001", "symptom": "\u0e08\u0e2d\u0e1f\u0e49\u0e32\u0e41\u0e25\u0e49\u0e27\u0e23\u0e35\u0e2a\u0e15\u0e32\u0e23\u0e4c\u0e17\u0e40\u0e2d\u0e07"}'
$id2 = ($r2.Content | ConvertFrom-Json).data.requestId
Call "09 PUT tech accepts  (expect 200)" "$B/$id2" Put '{"status": "\u0e01\u0e33\u0e25\u0e31\u0e07\u0e0b\u0e48\u0e2d\u0e21", "technicianId": "tec01"}' | Out-Null
Call "10 DELETE accepted   (expect 409)" "$B/$id2" Delete | Out-Null
Write-Host "`nDone. To run again: close and reopen 1_*.bat first."
Read-Host "Press Enter to close"
