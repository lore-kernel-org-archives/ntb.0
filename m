Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872277;
	b=kjnRda/Gc9o2UTu+kHo32/Qkwdk5o2rFwF2HZmTq+LVsP+/s/XG9XfNuta6kdc23NhO5
	 lM1JuJgnxUQvCvHhh5q67XoBTTaeNficJdGFnnQhWnoRplaximtarbb2McqpVCHVFhlbx
	 QMncFrW1j9TdlgYoXYWV7YM/EOlQ+ZdmpYQfQdDmAB2u5ykzhWgQ8bssPH40zjUmb2aus
	 9bskV8Gholq7d2LXXBmP9lF0gH03MydJoODAlPc9G8m9rV3aHdfUfLFOnshMGMEMY2Inz
	 g1gpwTDiPtnwx/Nm/ZKyNKNSWO82xGNsxydiof9vvVEsjy/vsDIL3NWIgGzozpFBI8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GS5e3B2LGDyvdwLE9DHcenvWqNxU0oiUP66kcF4CVU0=;
	b=tNhstnz50F+T9S7uBl6cJs1tScq0SHYWIzsrGA6enukPLGPjG5ZuYFi1Ccxz2+NNYlTQ
	 kWXe/0xXNlxm+xzsNN8mCdRWz394UQc8EqshGhGrFn1TpV1LS/Na+dV4Gdi/006pv7mC6
	 kVuRB/DnuBFmURfsmBW3hlWCMSInMvF040T/TB0sizOKBnTyWgJDRIakNHa5q30bXKnvh
	 JJeEYgWPQmo20WNJaYJa6JRkdw6ikKk7DLSp0tXDXHQM6uFmTsI9ZrkWzxmGGhdALF972
	 WSnfkHbIIbc3QRZrKapyvlZAmKionQbiacGGnK83kjJ+xBsvnEm1gYDGqZZE9DXAwHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GK69HdZv;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3D1606A32F
	for <ntb@lists.linux.dev>; Thu, 10 Dec 2026 03:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3D1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GK69HdZv
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so11699795e9.2
        for <ntb@lists.linux.dev>; Wed, 09 Dec 2026 19:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796872276; x=1797477076; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GS5e3B2LGDyvdwLE9DHcenvWqNxU0oiUP66kcF4CVU0=;
        b=GK69HdZvJlXnc2BELzd/3mHMz8ljwVs8+3okeauZa+XrZUoU1iVWmaJ/kGVW+D1mNd
         tmVXulpBUFMUr/6Pg+bKaYmhM0wvsobPppXqA4GztOTIQ4uwj5AnIgfsOZq0X6E6t27H
         n0pmiOqKyPsknuHKz5YObwF3Pe4Z8hYiZPVWem5PzgcyVVxVXkCfYs9RpL/t4NNQXCOS
         LLVzW8zflZgb0i3P4CCaRc4An5y/SbjmM8ouclnyID+ww6BgFvMMyMkEQegsLK7pTaz8
         tN+AyEFiLZiJrlQT6aZm78pAmOgZoNKnX+QIrGENWk9jcDglr7y+uPURM9rqc0vmjVxO
         /sXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872276; x=1797477076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GS5e3B2LGDyvdwLE9DHcenvWqNxU0oiUP66kcF4CVU0=;
        b=lSIIMvnHlJSAY/OD1ETQKypVnkgZrjNRWNUuAWwqoDt2sXZz6SDUjHuJT5Eaiv4lN0
         Ysk2oc41w8c3IswxzByqqyp+qbgINYrDLIP+1/2EWuPBVFCSB0GHQscu9GKZiwY4vz6z
         t2DT9n6tZduIQ8rO0c+AAlUrtqBLKkJynfLMGpK/ZnZYag7iGpNjZH8zKMvK1Fs1qwLG
         JCL0VrSNy3MvwEVYWNVaiMA3E+5+DMtv9U+vdVV9m7DqHvhSgKJJ1zoebzgZqpzuX/Cb
         hALZfvP10Ggp8colWL+bYDIhqyXuvN1PlD3ClGrCITXVK48XqsYygEJVJW39CoYRSYAS
         a+5w==
X-Forwarded-Encrypted: i=1; AL+hErEfKnCgjXuSqTFYj0LOspLPxkbH2gQ2L+X4d+1u9tqZfexLCyO3bo+TdK+64OZSBwEwd7c=@lists.linux.dev
X-Gm-Message-State: APuU4Z/jwjCNifkF2BMeRNp/Lct5SuWV/jWz0yVdvMMkL2pAAVQrLyrG
	BHeMWgTApATNcf3S6rtuUQ5NFsU/P5eZ5WPKG4BtLmLjN9kNjxLV8K3y
X-Gm-Gg: AZFdTZfr0qbpg/MPb+pT50udia8PUtG8SarchC0bQPEXgWO1bbyFsnMy7xUnQqE7ZLC
	GLFgOw5r6KXgBKRdlSfBmQA9kiDESCi/WuxnlJdt8//pPy1HFAUPrvYKdI2ZkTwpqVCcBQpxdJq
	8qZoZThTCrFqbn1wFHSu5sbO+uZwjFSFwYUI3dJMX3O6IN05kT0SNL5NIn5J26pVbHXdJojm3c4
	rDI1L85ICmBLUR9ncd3sloZZ+sOoTwYlXjXwXuhBABntn7skDKSuHP/6ojhKu1YvE4fOhAkmnMB
	Fa4x64xqadooa3ymrZ5Aics9EfXS/5aIr9HhVZl8m8VuoHcOzK0VLc3jDvzvodeDGS/y4ahZifu
	LElwQftGUZ1KYxGILhrTNRTlywLOm7zMvbsFawX1qiLp8QEq1Rj19Mt/d3JBAW3UngGppAZGRII
	h+pRS+rzx0AxOGa5Aufw03tABXTVdnXO+tBdEf+jviOhTf24/emiHTEU0ue6HKNX6lcr2aGukmh
	Mdg8nXCafKtZQ++RknyA0/Fkf/2tilGbszmSRu9M3gCTdb6ILlBSSXMte8HrA+Bj2vvwSddRnu7
	0SLP51Vh2BgBMfSzfHBZsk7nLiJsCuLfeJ/QiNjFfrX+vhWLD+1c5wHMRQwaQ4qSr0jg7I56diQ
	XC0WfwZwXNHhMT7yCCpCGDH7G0b/UJk2ZSAoKpYDKTVfSY18pv7PzwpLwD8tXYs9vpAbdVS6c5F
	JsLg8WiGlY0KZi
X-Received: by 2002:a05:600c:3506:b0:4a5:26b8:4507 with SMTP id 5b1f17b1804b1-4bc0ed516e3mr89548175e9.21.1796872275757;
        Wed, 09 Dec 2026 19:11:15 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a12c1f6sm30152825e9.0.2026.12.09.19.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:11:15 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] NTB: ntb_transport: Handle link events in one work item
Date: Thu, 10 Dec 2026 06:11:02 +0300
Message-Id: <20261210031104.2544-2-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
References: <20261210031104.2544-1-kaynak.oguzhan0@gmail.com>
X-Mailing-List: ntb@lists.linux.dev
List-Id: <ntb.lists.linux.dev>
List-Post: <mailto:ntb@lists.linux.dev>
List-Help: <mailto:ntb+help@lists.linux.dev>
List-Subscribe: <mailto:ntb+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntb+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntb+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Dave Jiang <dave.jiang@intel.com>

ntb_transport_event_callback() queues link_cleanup on a link-down and
link_work on a link-up. They are separate work items, so they can run in
either order. A cleanup that runs late cancels the pending link_work,
because link_is_up is still false, and nothing queues it again. Or it
tears down the link that link_work has just set up.

A late cleanup also clears the scratchpads after the peer has written
them for the next link-up, and the peer stops writing once it has read
ours. Either way the transport link stays down until the next link
event. It happens when ntb_transport probes shortly before the peer
enables its link.

Handle both directions in link_work. The event callback records a
link-down in a flag and always queues link_work. link_work tears the link
down first when the flag is set, then sets it up if the hardware link is
up. A work item never runs on two CPUs at once, so the teardown always
comes first and nothing has to cancel link_work.

Clear the scratchpads in the event callback, on the link-down itself,
before the peer can write them for the next link-up. ntb_spad_write() is
an MMIO or memory store on every driver with scratchpads, so this is
safe in the callback. Also clear them in probe before the link is
enabled, for values left by an earlier user of the device.

The old link_work ran the whole setup again on every link-up event. That
is what recovered a side that missed a link-down the peer saw.

Keep that recovery without resetting a live link. On an event while the
link is up, read back the VERSION we wrote into the peer's scratchpad.
The peer clears it only when it starts a new handshake. If it is gone,
tear down, drop the peer's stale VERSION and QP_LINKS, and set up again.

Tested on two KVM guests joined by an emulated NTB device (qemu-ntb).
With a test-only 200 ms delay of the link-down teardown to force the
order, the link came up in 50 of 50 rounds, against 39 of 50 before.

With the device dropping one end's link-down events, a load/unload churn
test passed 20 of 20 rounds. Without the VERSION read-back, that end
stayed down in the first round.

Fixes: 7b4f2d3c3b82 ("NTB: No sleeping in interrupt context")
Reported-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
Link: https://lore.kernel.org/r/20261206070959.8519-1-kaynak.oguzhan0@gmail.com/
Signed-off-by: Dave Jiang <dave.jiang@intel.com>
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
 drivers/ntb/ntb_transport.c | 104 +++++++++++++++++++++++++-----------
 1 file changed, 74 insertions(+), 30 deletions(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 3cf2d778b..40d1fdf36 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -253,8 +253,9 @@ struct ntb_transport_ctx {
 	u64 msi_db_mask;
 
 	atomic_t link_is_up;
+	/* NT_LINK_DOWN: set by a link-down event, cleared by link_work */
+	unsigned long link_flags;
 	struct delayed_work link_work;
-	struct work_struct link_cleanup;
 
 	struct dentry *debugfs_node_dir;
 
@@ -292,6 +293,8 @@ enum {
 #define NTB_QP_DEF_NUM_ENTRIES	100
 #define NTB_LINK_DOWN_TIMEOUT	10
 
+#define NT_LINK_DOWN		0
+
 static void ntb_transport_rxc_db(unsigned long data);
 static const struct ntb_ctx_ops ntb_transport_ops;
 static struct ntb_client ntb_transport_client;
@@ -1016,16 +1019,27 @@ static void ntb_qp_link_down(struct ntb_transport_qp *qp)
 	schedule_work(&qp->link_cleanup);
 }
 
-static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
+/*
+ * The scratchpad registers keep the values if the remote side goes down,
+ * blast them to give them a sane value the next time they are accessed.
+ * Called from the link event callback, so it must not sleep.
+ */
+static void ntb_transport_clear_spads(struct ntb_transport_ctx *nt)
 {
-	struct ntb_transport_qp *qp;
-	u64 qp_bitmap_alloc;
 	unsigned int i, count;
 
-	if (!atomic_read(&nt->link_is_up))
-		cancel_delayed_work_sync(&nt->link_work);
+	count = ntb_spad_count(nt->ndev);
+	for (i = 0; i < count; i++)
+		ntb_spad_write(nt->ndev, i, 0);
+}
 
-	guard(mutex)(&nt->link_event_lock);
+static void ntb_transport_link_teardown(struct ntb_transport_ctx *nt)
+{
+	struct ntb_transport_qp *qp;
+	u64 qp_bitmap_alloc;
+	unsigned int i;
+
+	lockdep_assert_held(&nt->link_event_lock);
 
 	atomic_set(&nt->link_is_up, false);
 
@@ -1042,32 +1056,22 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
 
 	for (i = 0; i < nt->mw_count; i++)
 		ntb_free_mw(nt, i);
-
-	/* The scratchpad registers keep the values if the remote side
-	 * goes down, blast them now to give them a sane value the next
-	 * time they are accessed
-	 */
-	count = ntb_spad_count(nt->ndev);
-	for (i = 0; i < count; i++)
-		ntb_spad_write(nt->ndev, i, 0);
-}
-
-static void ntb_transport_link_cleanup_work(struct work_struct *work)
-{
-	struct ntb_transport_ctx *nt =
-		container_of(work, struct ntb_transport_ctx, link_cleanup);
-
-	ntb_transport_link_cleanup(nt);
 }
 
+/*
+ * Clear the scratchpads on the link-down event itself, not in the work: a
+ * late clear can wipe what the peer writes for the next link-up, and the
+ * peer does not write again once it has read ours.
+ */
 static void ntb_transport_event_callback(void *data)
 {
 	struct ntb_transport_ctx *nt = data;
 
-	if (ntb_link_is_up(nt->ndev, NULL, NULL) == 1)
-		schedule_delayed_work(&nt->link_work, 0);
-	else
-		schedule_work(&nt->link_cleanup);
+	if (ntb_link_is_up(nt->ndev, NULL, NULL) != 1) {
+		ntb_transport_clear_spads(nt);
+		set_bit(NT_LINK_DOWN, &nt->link_flags);
+	}
+	mod_delayed_work(system_percpu_wq, &nt->link_work, 0);
 }
 
 static void ntb_transport_link_work(struct work_struct *work)
@@ -1082,6 +1086,38 @@ static void ntb_transport_link_work(struct work_struct *work)
 
 	guard(mutex)(&nt->link_event_lock);
 
+	/*
+	 * One work item handles both directions, so a link-down's teardown
+	 * always runs before the next link-up's setup.
+	 */
+	if (test_and_clear_bit(NT_LINK_DOWN, &nt->link_flags))
+		ntb_transport_link_teardown(nt);
+
+	if (ntb_link_is_up(ndev, NULL, NULL) != 1)
+		return;
+
+	/*
+	 * An event while the link is up. We may have missed a link-down the
+	 * peer saw: it then cleared its scratchpads, including the VERSION we
+	 * wrote, and waits for us to write them again. Otherwise leave the
+	 * live link alone.
+	 */
+	if (atomic_read(&nt->link_is_up)) {
+		if (ntb_peer_spad_read(ndev, PIDX, VERSION) ==
+		    NTB_TRANSPORT_VERSION)
+			return;
+		dev_info(&pdev->dev, "peer reset the link, setting it up again\n");
+		ntb_transport_link_teardown(nt);
+		/*
+		 * Drop what the peer wrote before its reset. VERSION is
+		 * enough for the link info: the peer rewrites the rest on
+		 * every try and writes VERSION last. It sets QP_LINKS bits
+		 * only after it has read the VERSION we write below.
+		 */
+		ntb_spad_write(ndev, VERSION, 0);
+		ntb_spad_write(ndev, QP_LINKS, 0);
+	}
+
 	/* send the local info, in the opposite order of the way we read it */
 
 	if (nt->use_msi) {
@@ -1443,7 +1479,13 @@ static int ntb_transport_probe(struct ntb_client *self, struct ntb_dev *ndev)
 
 	mutex_init(&nt->link_event_lock);
 	INIT_DELAYED_WORK(&nt->link_work, ntb_transport_link_work);
-	INIT_WORK(&nt->link_cleanup, ntb_transport_link_cleanup_work);
+
+	/*
+	 * Clear values left by an earlier user of the device before the link
+	 * is enabled; the link event below clears them only if the link is
+	 * down.
+	 */
+	ntb_transport_clear_spads(nt);
 
 	rc = ntb_set_ctx(ndev, nt, &ntb_transport_ops);
 	if (rc)
@@ -1487,7 +1529,6 @@ static void ntb_transport_free(struct ntb_client *self, struct ntb_dev *ndev)
 
 	/* Stop transport work before clients release their QPs. */
 	disable_delayed_work_sync(&nt->link_work);
-	disable_work_sync(&nt->link_cleanup);
 
 	ntb_bus_remove(nt);
 
@@ -1500,7 +1541,10 @@ static void ntb_transport_free(struct ntb_client *self, struct ntb_dev *ndev)
 			ntb_transport_free_queue(qp);
 	}
 
-	ntb_transport_link_cleanup(nt);
+	scoped_guard(mutex, &nt->link_event_lock) {
+		ntb_transport_link_teardown(nt);
+		ntb_transport_clear_spads(nt);
+	}
 	ntb_link_disable(ndev);
 	ntb_clear_ctx(ndev);
 
-- 
2.34.1

