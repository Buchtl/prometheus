
---

## **1. Connect Prometheus to Grafana**

1. Go to **Configuration → Data Sources → Add data source → Prometheus**.
2. Set the **URL** to `http://localhost:9090` (or your Prometheus host).
3. Save & test.

---

## **2. Add a Node Exporter dashboard**

Grafana has ready-made dashboards for Node Exporter metrics.

1. In Grafana, click **+ → Import**.
2. In the **Import via Grafana.com** field, enter dashboard ID `1860` (famous Node Exporter dashboard).
3. Select your Prometheus data source.
4. Click **Import**.

You’ll now see CPU load, memory, disk usage, network stats, etc.

---

## **3. Optional Enhancements**

* **Alerts** → In Grafana or Prometheus Alertmanager, configure thresholds (e.g., CPU > 90% for 5 minutes).
* **Persistent services** → Run Prometheus and Node Exporter as `systemd` services.
* **Multiple servers** → Add each server’s Node Exporter target in `prometheus.yml`.

