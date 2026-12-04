const fs = require('fs');
const path = require('path');
const bcrypt = require('bcryptjs');
const file = path.join(__dirname, '..', 'data', 'store.json');

function seed() {
  const now = new Date().toISOString();
  const users = [
    {id:1,email:'admin@dtsoft.vn',password_hash:bcrypt.hashSync('Admin@123',10),full_name:'Quản trị viên DTSoft',phone:'0900000001',role:'ADMIN',status:'ACTIVE',created_at:now},
    {id:2,email:'hr@dtsoft.vn',password_hash:bcrypt.hashSync('Hr@123456',10),full_name:'Chuyên viên nhân sự',phone:'0900000002',role:'HR',status:'ACTIVE',created_at:now},
    {id:3,email:'candidate@dtsoft.vn',password_hash:bcrypt.hashSync('Candidate@123',10),full_name:'Nguyễn Minh Anh',phone:'0900000003',role:'CANDIDATE',status:'ACTIVE',created_at:now}
  ];
  const companies=[{id:1,user_id:2,company_name:'Công ty TNHH Phát triển và Chuyển giao Phần mềm (DTSoft)',tax_code:'0101148771',address:'49 ngõ 203 Kim Ngưu, Hà Nội',website:'https://dtsoft.vn',description:'Doanh nghiệp phát triển và chuyển giao phần mềm.'}];
  const jobs=[
    {id:1,company_id:1,title:'Lập trình viên Backend Node.js',description:'Phát triển RESTful API, tối ưu cơ sở dữ liệu và phối hợp với nhóm Frontend.',requirements:'Node.js, ExpressJS, SQL; tư duy giải quyết vấn đề tốt.',salary_min:15000000,salary_max:25000000,location:'Hà Nội',job_type:'FULL_TIME',deadline:'2027-03-31',status:'APPROVED',created_at:now},
    {id:2,company_id:1,title:'Lập trình viên Frontend',description:'Xây dựng giao diện web responsive, tối ưu trải nghiệm người dùng.',requirements:'HTML, CSS, JavaScript, Bootstrap hoặc React.',salary_min:12000000,salary_max:22000000,location:'Hà Nội',job_type:'FULL_TIME',deadline:'2027-03-20',status:'APPROVED',created_at:now},
    {id:3,company_id:1,title:'Nhân viên kiểm thử phần mềm (Tester)',description:'Thiết kế test case, kiểm thử chức năng và ghi nhận lỗi.',requirements:'Kiến thức kiểm thử phần mềm, Postman là lợi thế.',salary_min:10000000,salary_max:18000000,location:'Hà Nội',job_type:'HYBRID',deadline:'2027-04-10',status:'APPROVED',created_at:now},
    {id:4,company_id:1,title:'Chuyên viên triển khai phần mềm',description:'Khảo sát nghiệp vụ, cấu hình và hướng dẫn khách hàng sử dụng phần mềm.',requirements:'Giao tiếp tốt, sẵn sàng đi công tác.',salary_min:11000000,salary_max:19000000,location:'Hà Nội',job_type:'FULL_TIME',deadline:'2027-04-15',status:'PENDING',created_at:now}
  ];
  return {users,companies,jobs,profiles:[{id:1,user_id:3,education:'Đại học',experience_years:1,skills:'JavaScript, SQL, HTML, CSS',summary:'Ứng viên quan tâm phát triển phần mềm.',cv_file_path:null}],applications:[],interviews:[],seq:{users:4,companies:2,jobs:5,profiles:2,applications:1,interviews:1}};
}
function ensure(){ if(!fs.existsSync(file)){fs.mkdirSync(path.dirname(file),{recursive:true});fs.writeFileSync(file,JSON.stringify(seed(),null,2));} }
function read(){
  ensure();
  const db=JSON.parse(fs.readFileSync(file,'utf8'));
  // Bổ sung các bảng dữ liệu mới cho bản nâng cấp mà không làm mất dữ liệu cũ.
  // Chuẩn hóa mọi mảng để dữ liệu từ các phiên bản cũ không làm hỏng API hồ sơ/chat.
  for (const key of ['users','companies','jobs','profiles','applications','interviews','notifications','status_history','messages','application_activity']) {
    if (!Array.isArray(db[key])) db[key] = [];
  }
  db.seq=db.seq||{};
  db.seq.notifications=db.seq.notifications||((db.notifications.reduce((m,x)=>Math.max(m,x.id||0),0))+1);
  db.seq.status_history=db.seq.status_history||((db.status_history.reduce((m,x)=>Math.max(m,x.id||0),0))+1);
  db.seq.messages=db.seq.messages||((db.messages.reduce((m,x)=>Math.max(m,x.id||0),0))+1);
  db.seq.application_activity=db.seq.application_activity||((db.application_activity.reduce((m,x)=>Math.max(m,x.id||0),0))+1);
  // Khởi tạo mốc lịch sử cho các hồ sơ đã tồn tại từ phiên bản trước.
  for(const a of db.applications||[]){
    if(!db.status_history.some(h=>h.application_id===a.id)){
      db.status_history.push({id:db.seq.status_history++,application_id:a.id,from_status:null,to_status:'SUBMITTED',actor:'SYSTEM',note:'Đã nộp hồ sơ (dữ liệu kế thừa)',created_at:a.applied_at||new Date().toISOString()});
      if(a.status&&a.status!=='SUBMITTED')db.status_history.push({id:db.seq.status_history++,application_id:a.id,from_status:'SUBMITTED',to_status:a.status,actor:'SYSTEM',note:'Trạng thái hiện tại khi nâng cấp hệ thống',created_at:a.applied_at||new Date().toISOString()});
    }
  }
  return db;
}
function write(db){fs.writeFileSync(file,JSON.stringify(db,null,2));}
module.exports={read,write};
