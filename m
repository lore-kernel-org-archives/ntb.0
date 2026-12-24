Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131988;
	b=uTeDegi9CWDDR9zsHRXQK7LJWzoIYFKAFmuU5bfX1NFE2/HsX038S3iJqf56YQv82TLN
	 cNsHebcbF2bXQYqCKEU0/3ghA5WEGMXL/Ab3nZh7FwLvIN0qGfQzTMl7DVY1urbuwzdk8
	 OWz9Wmu7KUOJnEwrFMZYpm6T6dskaMHIIhT+ayGGpYrUFNy0DsDX0S9rtYT7qfPM6UUhF
	 08y/k1D+DJ4xiYsc3XYEHFhMJh9a4IXz7nPgRAeUMrLhXdv6vdZkO1XLKnEBCLqPMRV4B
	 KYn7K1j4MMK1pjnKRBbaUQGVYQxYrysrRSqo/PgWmYbITGw7YeOovDQstL7KCtMxFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=15+Yl5+geJXYQ/4a90uRYHmRLN9pS5TiO0iZt2vG2Hc=;
	b=rleyukhrpQEX5jjkFfJI/QgFOHuM+KOLjP6WjtSNvfweX22BzzcBXrH40zAOlNFJld+4
	 IZbYaH093ehzFuIQTiL3bn6O+IsMgpo6DFoaVFJrVHRVmpY1U3Z70PEsd2n64qu6sZpv1
	 72BXM+OIfQLhB/aJgJYGHF493LcOuvl5UVXVkshB5oB0eoqQ5gksKJIW896TDQFHE/80X
	 9GFZa9gTC4K+gwDjOCX9bT6Gqx6cbt9UI1GTj4a69CozgQBxxLHcKp10XhYspmGErNc3j
	 tJDBhP1il7FRUKS9+56gJ3kGTKRk1R4HPDfEaP/9A/Ff2zrBA1kDPdzvhcAQWD85LZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCD9Jlm9;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7A2606A321
	for <ntb@lists.linux.dev>; Thu, 24 Dec 2026 17:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A7A2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCD9Jlm9
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so27489685e9.1
        for <ntb@lists.linux.dev>; Thu, 24 Dec 2026 09:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131986; x=1798736786; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=15+Yl5+geJXYQ/4a90uRYHmRLN9pS5TiO0iZt2vG2Hc=;
        b=fCD9Jlm9pF3f9LVAllP1MxFECH4angTVsoAk2g/B26vubg3734qe6lIHCHq22pQNUA
         aNIfyctcb/Z0ChXfvnKMZThbgtkyF99Io2Xzs2j1cJ71iIR4JD0OFPqAM9WaAi6zgjdk
         hAZnYWT+wyLFIK/I9OCsmtcjFv2rLpH6nJL0zoCczfsE6Aa3VmMFzCoxDhRkTXG8ZEPI
         ZhnhdPv32+WOQgc9WlsTPnahpbSG/Nls+XuFhxN1LieWtj9h9+hCqHWMxVouwwfkkQrl
         D19iE0qQJemi8wqeHcb922E5t0fkLKfoxmVsEqDUEud3dia43m8uArlIiICEuup4oWw5
         kBGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131986; x=1798736786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=15+Yl5+geJXYQ/4a90uRYHmRLN9pS5TiO0iZt2vG2Hc=;
        b=HLVnyxrFkmhDKbMqQYHRxSNKkT/ukmDonu515blUXSVuhGgzPUnibfv9qtCVSt2tGS
         jkI5zXMKELS0ZAK5+QgsgTFgAB7PX86YNkafhEYQdxYv52TBhZWqhV1TbqRnmq3c+h9I
         X2F/S02vmuuPuoelfEY3JtrTB7to4NEn81/HZicH8SjVqAwy4ya0ocVOl+Jhpe175sKB
         r6jMTBn5gC8ldGxU2WZZQ2pg7gWtu2kuMveKUJkyvuFZY4krToLWFpVzHjGqlssIETpY
         aRw0vBg1/tDeMz7fk1svWInNpo8p48iW2VwGziZ2Y5K7MHoQ/IQxrCV5bgNouYjcWUs8
         pDTw==
X-Forwarded-Encrypted: i=1; AL+hErE2yz7lUyU6OeP79HiTUFlWlNhDbWWbdcre+0ZlsWhsMGgHGAm8B4PsJwTvy+QyJx+GAQo=@lists.linux.dev
X-Gm-Message-State: AB4q+uE/9sWGKx9WVMDJ/2O0AUMgWYyNHcrbbvh1zj3yCo8Wt2uEF6JT
	GEsSQE9EsXNhyO2pPmHIOZt4c1YpgHv3U+ZZadpmDqzXVll6QJSgmrE2mDf1OV/S
X-Gm-Gg: AZFdTZfLkFBwgFMuTJGJV4cNoi8atv4goXsxVpncL6GIwAOZzC8UMwr6qlxAJiobYcA
	kFuuY40OPvjvbsSQXhHSNGu0V7ahZSgh5Hqo3d+bpmFEx+YB0IntHgEsSqqafyV0hYP7vtvycgm
	774btOxvndUtKF2QcoSiQ0o067ZxAtADhFTNy1UXdCGJEmeiZzVgkTsg6QaStjb542lHEfbjXMe
	hiMdvgrqVznKvMAQ/3gT+jdJDYAfP+cx0rr+kBVlM7gI9BdIe8DrFir3glVtN9Mp2w2lY/MVuHO
	J0ZKEtICAwnpN4d/OCVihz7EvaKXAqBNPJVZM7a3pTbWGt6GYUqkK9L9vzDIpAw+tHMsNO7mxgc
	+svgAUDUrV81Pa47192+1zZr41EVI6WyirJrSRIdGLvCqpzA3dNMMHONl3c8OYrKPEIiU3FBUug
	Z9kRAaGCMaFC9iV8cRLimLe4pYcFIIRmTbynPuCWm7TSsfC6WxGa5tua1RPNjX6N2KNhLx9tmBh
	4Xx752YyhOTZo3ihTmKXj07qIM6+h/vA1S9FiEFMIADwqqgmXDxnXimfazXdiudLiKCb3HW46MB
	OWD/zoDMbI5iwDdoVT2eitRavyTwPp54I3JMMpi8Ku05UQIYuwTamSpC51AmRSJfOtyEFbu0zu3
	6LL15p+mZEnsDZrOfws/Tnf79C0cK5ZLqPJ6nDiA2WM8iLQ4emFKKtTAAxQYQXfnj3+yXAKDNVq
	vlpBmEC2r78vBb3qIqVq2roew6uE2QFeEPrQ==
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id 5b1f17b1804b1-4bdcf8958efmr148128985e9.8.1798131985461;
        Thu, 24 Dec 2026 09:06:25 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm16683657f8f.10.2026.12.24.09.06.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:06:25 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Koichiro Den <den@valinux.co.jp>,
	Jon Mason <jdmason@kudzu.us>
Cc: Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] NTB: ntb_transport: Wait for remote_rx_info readers before freeing an MW
Date: Thu, 24 Dec 2026 20:06:14 +0300
Message-Id: <20261224170614.35695-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261127020533.2481725-1-den@valinux.co.jp>
References: <20261127020533.2481725-1-den@valinux.co.jp>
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

qp->remote_rx_info points into the inbound MW buffer. ntb_free_mw()
clears it and then frees the buffer at once, but
ntb_transport_tx_free_entry() reads the pointer without a lock from a
client's TX paths (ntb_netdev's xmit, TX completion handler and
tx_timer), and a reader that has already loaded the pointer goes on to
read the freed buffer.

Transport removal stops ntb_netdev before freeing the MWs, but a link-down
cleanup does not. When the link drops without a QP link-down message from
the peer (the peer crashes, is reset, or the link is cut), the cleanup
frees the MWs while ntb_netdev may still be sending:

  BUG: KASAN: use-after-free in ntb_transport_tx_free_entry+0x181/0x1c0 [ntb_transport]
  Read of size 4 at addr ffff8880093ffffc by task udpflood/391
   ntb_transport_tx_free_entry+0x181/0x1c0 [ntb_transport]
   ntb_netdev_maybe_stop_tx+0xd5/0x3b0 [ntb_netdev]
   ntb_netdev_start_xmit+0x91/0x350 [ntb_netdev]
   dev_hard_start_xmit+0x11b/0x590

Make remote_rx_info an RCU pointer: read it under rcu_read_lock() in
ntb_transport_tx_free_entry(), the debugfs stats and
ntb_qp_link_down_reset(), and wait for readers with synchronize_rcu()
after clearing it and before freeing the buffer. Where all MWs are
freed, clear the pointers of all of them first and wait once. All
callers can sleep. Set the entry before publishing the pointer in
ntb_transport_setup_qp_mw().

Written with an AI coding assistant (Claude); not tested on NTB hardware.

Fixes: e74bfeedad08 ("NTB: Add flow control to the ntb_netdev")
Cc: stable@vger.kernel.org
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---
This applies on top of Koichiro Den's v4 series [1]. 12/15 and 13/15
there add the READ_ONCE()/WRITE_ONCE() accesses and the NULL clear on a
link-down that this changes; the clear leaves a window for a reader that
has already loaded the pointer.

It is made against v4 alone. On top of the link-up series I posted
for Dave's approach, it needs a small rebase (the link-down cleanup is
ntb_transport_link_teardown() there); I can send that version instead.

Tested on two KVM guests joined by an emulated NTB device (qemu-ntb)
with KASAN, with a UDP load from one guest while the host stops the
other guest's QEMU, and a test-only 2 ms delay between loading the
pointer and using it: without this patch KASAN reported the
use-after-free above in the second round; with it, the delayed reader
overlapped the link-down cleanup in 18 of 20 rounds and there was no
report.

[1] https://lore.kernel.org/r/20261127020533.2481725-1-den@valinux.co.jp/

 drivers/ntb/ntb_transport.c | 100 +++++++++++++++++++++++++++---------
 1 file changed, 76 insertions(+), 24 deletions(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 3cf2d778b..871e70965 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -58,6 +58,7 @@
 #include <linux/kthread.h>
 #include <linux/module.h>
 #include <linux/pci.h>
+#include <linux/rcupdate.h>
 #include <linux/slab.h>
 #include <linux/seq_file.h>
 #include <linux/types.h>
@@ -151,7 +152,12 @@ struct ntb_transport_qp {
 	u64 qp_bit;
 
 	struct ntb_rx_info __iomem *rx_info;
-	struct ntb_rx_info *remote_rx_info;
+	/*
+	 * Points into the inbound MW buffer. Read under rcu_read_lock();
+	 * ntb_unpublish_mw() clears it, and the MW is freed only after the
+	 * readers that still hold it are done.
+	 */
+	struct ntb_rx_info __rcu *remote_rx_info;
 
 	void (*tx_handler)(struct ntb_transport_qp *qp, void *qp_data,
 			   void *data, int len);
@@ -518,9 +524,11 @@ static int ntb_qp_debugfs_stats_show(struct seq_file *s, void *v)
 	seq_printf(s, "tx_err_no_buf - %llu\n", qp->tx_err_no_buf);
 	seq_printf(s, "tx_mw - \t0x%p\n", qp->tx_mw);
 	seq_printf(s, "tx_index (H) - \t%u\n", qp->tx_index);
-	remote_rx_info = READ_ONCE(qp->remote_rx_info);
+	rcu_read_lock();
+	remote_rx_info = rcu_dereference(qp->remote_rx_info);
 	if (remote_rx_info)
 		seq_printf(s, "RRI (T) - \t%u\n", remote_rx_info->entry);
+	rcu_read_unlock();
 	seq_printf(s, "tx_max_entry - \t%u\n", qp->tx_max_entry);
 	seq_printf(s, "free tx - \t%u\n", ntb_transport_tx_free_entry(qp));
 	seq_putc(s, '\n');
@@ -592,6 +600,7 @@ static int ntb_transport_setup_qp_mw(struct ntb_transport_ctx *nt,
 	struct ntb_transport_mw *mw;
 	struct ntb_dev *ndev = nt->ndev;
 	struct ntb_queue_entry *entry;
+	struct ntb_rx_info *remote_rx_info;
 	unsigned int rx_size, num_qps_mw;
 	unsigned int mw_num, mw_count, qp_count;
 	unsigned int i;
@@ -614,8 +623,7 @@ static int ntb_transport_setup_qp_mw(struct ntb_transport_ctx *nt,
 	rx_size = (unsigned int)mw->xlat_size / num_qps_mw;
 	qp->rx_buff = mw->virt_addr + rx_size * (qp_num / mw_count);
 	rx_size -= sizeof(struct ntb_rx_info);
-
-	WRITE_ONCE(qp->remote_rx_info, qp->rx_buff + rx_size);
+	remote_rx_info = qp->rx_buff + rx_size;
 
 	/* Due to housekeeping, there must be atleast 2 buffs */
 	qp->rx_max_frame = min(transport_mtu, rx_size / 2);
@@ -639,7 +647,8 @@ static int ntb_transport_setup_qp_mw(struct ntb_transport_ctx *nt,
 		qp->rx_alloc_entry++;
 	}
 
-	qp->remote_rx_info->entry = qp->rx_max_entry - 1;
+	remote_rx_info->entry = qp->rx_max_entry - 1;
+	rcu_assign_pointer(qp->remote_rx_info, remote_rx_info);
 
 	/* setup the hdr offsets with 0's */
 	for (i = 0; i < qp->rx_max_entry; i++) {
@@ -778,20 +787,25 @@ static void ntb_transport_msi_desc_changed(void *data)
 	ntb_peer_db_set(nt->ndev, nt->msi_db_mask);
 }
 
-static void ntb_free_mw(struct ntb_transport_ctx *nt, int num_mw)
+/* Drop references from every QP using this MW. */
+static void ntb_unpublish_mw(struct ntb_transport_ctx *nt, int num_mw)
 {
-	struct ntb_transport_mw *mw = &nt->mw_vec[num_mw];
-	struct device *dma_dev = ntb_get_dma_dev(nt->ndev);
 	unsigned int i;
 
-	if (!mw->virt_addr)
-		return;
-
-	/* Drop references from every QP using this MW. */
 	for (i = num_mw; i < nt->qp_count; i += nt->mw_count) {
 		nt->qp_vec[i].rx_buff = NULL;
-		WRITE_ONCE(nt->qp_vec[i].remote_rx_info, NULL);
+		RCU_INIT_POINTER(nt->qp_vec[i].remote_rx_info, NULL);
 	}
+}
+
+/* Free an MW whose references ntb_unpublish_mw() has dropped. */
+static void __ntb_free_mw(struct ntb_transport_ctx *nt, int num_mw)
+{
+	struct ntb_transport_mw *mw = &nt->mw_vec[num_mw];
+	struct device *dma_dev = ntb_get_dma_dev(nt->ndev);
+
+	if (!mw->virt_addr)
+		return;
 
 	ntb_mw_clear_trans(nt->ndev, PIDX, num_mw);
 	dma_free_attrs(dma_dev, mw->alloc_size, mw->alloc_addr,
@@ -803,6 +817,41 @@ static void ntb_free_mw(struct ntb_transport_ctx *nt, int num_mw)
 	mw->virt_addr = NULL;
 }
 
+/*
+ * ntb_transport_tx_free_entry() can run in a client's TX path at any time,
+ * also during a link-down cleanup: after dropping the references, wait for
+ * readers that still hold the old remote_rx_info before freeing.
+ */
+static void ntb_free_mw(struct ntb_transport_ctx *nt, int num_mw)
+{
+	if (!nt->mw_vec[num_mw].virt_addr)
+		return;
+
+	ntb_unpublish_mw(nt, num_mw);
+	synchronize_rcu();
+	__ntb_free_mw(nt, num_mw);
+}
+
+/* Free all MWs, with one wait for readers. */
+static void ntb_free_mws(struct ntb_transport_ctx *nt)
+{
+	bool allocated = false;
+	int i;
+
+	for (i = 0; i < nt->mw_count; i++) {
+		if (!nt->mw_vec[i].virt_addr)
+			continue;
+		ntb_unpublish_mw(nt, i);
+		allocated = true;
+	}
+	if (!allocated)
+		return;
+
+	synchronize_rcu();
+	for (i = 0; i < nt->mw_count; i++)
+		__ntb_free_mw(nt, i);
+}
+
 static int ntb_alloc_mw_buffer(struct ntb_transport_mw *mw,
 			       struct device *ntb_dev, size_t align)
 {
@@ -948,9 +997,11 @@ static void ntb_qp_link_down_reset(struct ntb_transport_qp *qp)
 	struct ntb_rx_info *remote_rx_info;
 
 	ntb_qp_link_context_reset(qp);
-	remote_rx_info = READ_ONCE(qp->remote_rx_info);
+	rcu_read_lock();
+	remote_rx_info = rcu_dereference(qp->remote_rx_info);
 	if (remote_rx_info)
 		remote_rx_info->entry = qp->rx_max_entry - 1;
+	rcu_read_unlock();
 }
 
 static void ntb_transport_schedule_qp_link(struct ntb_transport_qp *qp,
@@ -1040,8 +1091,7 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
 			cancel_delayed_work_sync(&qp->link_work);
 		}
 
-	for (i = 0; i < nt->mw_count; i++)
-		ntb_free_mw(nt, i);
+	ntb_free_mws(nt);
 
 	/* The scratchpad registers keep the values if the remote side
 	 * goes down, blast them now to give them a sane value the next
@@ -1175,8 +1225,7 @@ static void ntb_transport_link_work(struct work_struct *work)
 	return;
 
 out1:
-	for (i = 0; i < nt->mw_count; i++)
-		ntb_free_mw(nt, i);
+	ntb_free_mws(nt);
 
 	/* if there's an actual failure, we should just bail */
 	if (rc < 0)
@@ -1504,10 +1553,9 @@ static void ntb_transport_free(struct ntb_client *self, struct ntb_dev *ndev)
 	ntb_link_disable(ndev);
 	ntb_clear_ctx(ndev);
 
-	for (i = nt->mw_count; i--; ) {
-		ntb_free_mw(nt, i);
+	ntb_free_mws(nt);
+	for (i = nt->mw_count; i--; )
 		iounmap(nt->mw_vec[i].vbase);
-	}
 
 	kfree(nt->qp_vec);
 	kfree(nt->mw_vec);
@@ -2574,14 +2622,18 @@ EXPORT_SYMBOL_GPL(ntb_transport_max_size);
 
 unsigned int ntb_transport_tx_free_entry(struct ntb_transport_qp *qp)
 {
-	struct ntb_rx_info *remote_rx_info = READ_ONCE(qp->remote_rx_info);
+	struct ntb_rx_info *remote_rx_info;
 	unsigned int head = qp->tx_index;
 	unsigned int tail;
 
-	if (!remote_rx_info)
+	rcu_read_lock();
+	remote_rx_info = rcu_dereference(qp->remote_rx_info);
+	if (!remote_rx_info) {
+		rcu_read_unlock();
 		return 0;
-
+	}
 	tail = remote_rx_info->entry;
+	rcu_read_unlock();
 
 	return tail >= head ? tail - head : qp->tx_max_entry + tail - head;
 }

base-commit: 0aa2e6bc39f17e1199345aaf21278e3ea25e6036
prerequisite-patch-id: b954941a7a66ae77636ddc401305db31689138c9
prerequisite-patch-id: e6ed5be0fbead6a3c00bbc42153eabcaf42d11fb
prerequisite-patch-id: 3f510b83fbf9240c64ea6115de25ac8ef8642529
prerequisite-patch-id: 8a4e919a25055c8f3bbed01def07b5bfbbcc25fb
prerequisite-patch-id: 4145d6956e9f03f3c425f093b68f6b617290302b
prerequisite-patch-id: a83d11a915d2edd5ee5ffb82f7656cda47161545
prerequisite-patch-id: 06ff83ea4246b902816f01268849e6f5edc7cf64
prerequisite-patch-id: 1add4889fcfc25e4e111c0103ca947ad301e2e4c
prerequisite-patch-id: cdfac2a4b47b92c9b5c454dbd047577284190c94
prerequisite-patch-id: 1bafe7eb5b5db9a3fe355162d6ac30d3cc77507e
prerequisite-patch-id: 050f5390a0004e80e56187512162195e657dda36
prerequisite-patch-id: 369b25058434db698967792ac21df54d0f6a4dd3
prerequisite-patch-id: 91c68f035371cd778436877a73afba71e07ae881
prerequisite-patch-id: 8e043b113b4d5538a30c4df4babc1d70ba227474
prerequisite-patch-id: bd22304fa63b345a852032f369fa98bc19e7b2ab
-- 
2.34.1

