db.user.insert({"_id":"1","username":"xyz@1","name":"Alfred","address":"huntington ave"});
db.user.insert({"_id":"2","username":"abc@2","name":"Benzamin","address":"tremont street"});
db.user.insert({"_id":"3","username":"lmn@9","name":"Toby","address":"washington street"});
db.user.insert({"_id":"4","username":"pqr@3","name":"John","address":"tremont street"});
db.user.insert({"_id":"5","username":"tuv@1","name":"Ken","address":"tremont ave"});
db.user.insert({"_id":"6","username":"ijk@5","name":"Adam","address":"washington street"});
db.user.insert({"_id":"7","username":"qwerty@1","name":"James","address":"washington street"});
db.user.insert({"_id":"8","username":"mno@8","name":"Mike","address":"huntington ave"});
db.user.insert({"_id":"9","username":"qrs@4","name":"Adam","address":"huntington ave"});
db.user.insert({"_id":"10","username":"hij@7","name":"Harry","address":"tremont street"});


db.pothole_complaint.insert({"_id":1,"pothole_id":"p101","location":"neu, huntington ave", "road_type":"local road", "username":"xyz@1", "department_id":"d123"});
db.pothole_complaint.insert({"_id":2,"pothole_id":"p103","location":"neu, huntington ave", "road_type":"local road", "username":"mno@8", "department_id":"d123"});
db.pothole_complaint.insert({"_id":3,"pothole_id":"p105","location":"roxbury, tremont street", "road_type":"local_road", "username":"abc@2", "department_id":"d456"});
db.pothole_complaint.insert({"_id":4,"pothole_id":"p107","location":"roxbury, tremont street", "road_type":"local_road", "username":"hij@7", "department_id":"d456"});
db.pothole_complaint.insert({"_id":5,"pothole_id":"p109","location":"jamaica plain, washington street", "road_type":"highway", "username":"lmn@9", "department_id":"d789"});


db.road_transportation_department.insert({"_id":1,"department_id":"d123","state":"MA","county":"Fenway","office_address":"65 abc st"});
db.road_transportation_department.insert({"_id":2,"department_id":"d456","state":"MA","county":"Mission Hill","office_address":"56 st"});
db.road_transportation_department.insert({"_id":3,"department_id":"d890","state":"MA","county":"Brookline","office_address":"678 st"});
db.road_transportation_department.insert({"_id":4,"department_id":"d678","state":"MA","county":"Quincy","office_address":"54 st"});
db.road_transportation_department.insert({"_id":5,"department_id":"d456","state":"MA","county":"Roxbury","office_address":"234 st"});

db.road_transportation_department.find({});

db.pothole_complaint.find({$and:[{location:"neu, huntington ave"},{department_id:"d123"}]})

db.user.aggregate([{$group:{
        _id:"$address", "count": { "$sum": 1 }
}}])