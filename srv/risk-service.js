module.exports = (srv) => {
  srv.after('READ', 'Risks', (data) => {
    const setCriticality = (risk) => {
      switch (risk.prio_code) {
        case 'H':
          risk.criticality = 1; // 🔴 Red
          break;
        case 'M':
          risk.criticality = 2; // 🟡 Yellow
          break;
        case 'L':
          risk.criticality = 3; // 🟢 Green
          break;
        default:
          risk.criticality = 0; // ⚪ Neutral
      }
    };

    if (Array.isArray(data)) {
      data.forEach(setCriticality);
    } else {
      setCriticality(data);
    }

  });

};