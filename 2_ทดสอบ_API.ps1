# คลิกขวา > Run with PowerShell (ต้องเปิด 1_ติดตั้งและรัน.bat ค้างไว้ก่อน)
$B = "http://localhost:3000/api/v1/repair-requests"
function J($s){ [Text.Encoding]::UTF8.GetBytes($s) }
function Show($name,$code){ Write-Host ("{0,-38} -> {1}" -f $name,$code) -ForegroundColor $(if($code -lt 400){'Green'}else{'Yellow'}) }
function Call($name,$url,$method='Get',$body=$null){
  try{ $r = Invoke-WebRequest $url -Method $method -ContentType "application/json; charset=utf-8" -Body $body -UseBasicParsing; Show $name $r.StatusCode; return $r }
  catch{ Show $name $_.Exception.Response.StatusCode.value__ }
}
Call "01 GET ทั้งหมด (200)" $B | Out-Null
$r = Call "02 POST แจ้งซ่อมใหม่ (201)" $B Post (J '{"computerId":"LAB2-PC05","roomId":"LAB2","reporterId":"tch001","symptom":"จอฟ้าแล้วรีสตาร์ทเอง"}')
$id = ([Text.Encoding]::UTF8.GetString($r.RawContentStream.ToArray()) | ConvertFrom-Json).data.requestId
Call "03 GET ตาม id (200)" "$B/$id" | Out-Null
Call "04 PUT อัปเดตสถานะ (200)" "$B/$id" Put (J '{"status":"รออะไหล่","resultNote":"ต้องเปลี่ยน RAM"}') | Out-Null
Call "05 POST ข้อมูลไม่ครบ (400)" $B Post (J '{"computerId":"x"}') | Out-Null
Call "06 GET id ไม่มีอยู่ (404)" "$B/99999" | Out-Null
Call "07 DELETE ยกเลิก (204)" "$B/$id" Delete | Out-Null
Call "08 GET ที่ลบแล้ว (404)" "$B/$id" | Out-Null
Call "09 PUT ช่างรับงาน id 1 (200)" "$B/1" Put (J '{"status":"กำลังซ่อม","technicianId":"tec01"}') | Out-Null
Call "10 DELETE งานที่ช่างรับแล้ว (409)" "$B/1" Delete | Out-Null
Write-Host "`nเสร็จ (รันซ้ำให้ปิด-เปิด 1_ติดตั้งและรัน.bat ใหม่ก่อน)"
Read-Host "กด Enter เพื่อปิด"
