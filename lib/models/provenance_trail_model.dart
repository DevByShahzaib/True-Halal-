class ProvenanceTrailModel {
  int? id;
  String? animalType;
  int? quantity;
  String? breed;
  String? batchNumber;
  String? blockchainId;
  String? createdAt;
  String? updatedAt;
  CurrentOwner? currentOwner;
  List<TransferHistory>? transferHistory;

  ProvenanceTrailModel(
      {this.id,
      this.animalType,
      this.quantity,
      this.breed,
      this.batchNumber,
      this.blockchainId,
      this.createdAt,
      this.updatedAt,
      this.currentOwner,
      this.transferHistory});

  ProvenanceTrailModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    animalType = json['animal_type'];
    quantity = json['quantity'];
    breed = json['breed'];
    batchNumber = json['batch_number'];
    blockchainId = json['blockchain_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    currentOwner = json['current_owner'] != null
        ? CurrentOwner.fromJson(json['current_owner'])
        : null;
    if (json['transfer_history'] != null) {
      transferHistory = <TransferHistory>[];
      json['transfer_history'].forEach((v) {
        transferHistory!.add(TransferHistory.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['animal_type'] = animalType;
    data['quantity'] = quantity;
    data['breed'] = breed;
    data['batch_number'] = batchNumber;
    data['blockchain_id'] = blockchainId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (currentOwner != null) {
      data['current_owner'] = currentOwner!.toJson();
    }
    if (transferHistory != null) {
      data['transfer_history'] =
          transferHistory!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CurrentOwner {
  int? id;
  String? name;
  String? walletAddress;
  String? batchStatus;

  CurrentOwner({this.id, this.name, this.walletAddress, this.batchStatus});

  CurrentOwner.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    walletAddress = json['wallet_address'];
    batchStatus = json['batch_status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['wallet_address'] = walletAddress;
    data['batch_status'] = batchStatus;
    return data;
  }
}

class TransferHistory {
  int? id;
  int? fromStakeholder;
  String? fromStakeholderName;
  String? fromStakeholderRole;
  int? toStakeholder;
  String? toStakeholderName;
  String? toStakeholderRole;
  String? assignedAt;
  String? acceptedAt;
  Null? createTransactionHash;
  String? transferTransactionHash;
  String? acceptTransactionHash;
  String? status;

  TransferHistory(
      {this.id,
      this.fromStakeholder,
      this.fromStakeholderName,
      this.fromStakeholderRole,
      this.toStakeholder,
      this.toStakeholderName,
      this.toStakeholderRole,
      this.assignedAt,
      this.acceptedAt,
      this.createTransactionHash,
      this.transferTransactionHash,
      this.acceptTransactionHash,
      this.status});

  TransferHistory.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fromStakeholder = json['from_stakeholder'];
    fromStakeholderName = json['from_stakeholder_name'];
    fromStakeholderRole = json['from_stakeholder_role'];
    toStakeholder = json['to_stakeholder'];
    toStakeholderName = json['to_stakeholder_name'];
    toStakeholderRole = json['to_stakeholder_role'];
    assignedAt = json['assigned_at'];
    acceptedAt = json['accepted_at'];
    createTransactionHash = json['create_transaction_hash'];
    transferTransactionHash = json['transfer_transaction_hash'];
    acceptTransactionHash = json['accept_transaction_hash'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['from_stakeholder'] = fromStakeholder;
    data['from_stakeholder_name'] = fromStakeholderName;
    data['from_stakeholder_role'] = fromStakeholderRole;
    data['to_stakeholder'] = toStakeholder;
    data['to_stakeholder_name'] = toStakeholderName;
    data['to_stakeholder_role'] = toStakeholderRole;
    data['assigned_at'] = assignedAt;
    data['accepted_at'] = acceptedAt;
    data['create_transaction_hash'] = createTransactionHash;
    data['transfer_transaction_hash'] = transferTransactionHash;
    data['accept_transaction_hash'] = acceptTransactionHash;
    data['status'] = status;
    return data;
  }
}
