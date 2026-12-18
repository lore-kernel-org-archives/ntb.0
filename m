Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566808;
	b=J3bEwIAwj+QjHnPJBCisfNSBdcpHVB4pilmsQapIUeFr5tPbUdPwcIyc1vfOBsRVDnX7
	 1rGDlw0dTc4gIyl3hbnepMWQNekvlWx/R7xntkdplKTSdU851Cpg1f/bfAzQg9XrwJ2Pu
	 6nULZO4Qj72eZaQDICH6hJh8CWXh0BTykO6TOJ4V4nDtcb3rECrVRH8p2kU3akOIsyysT
	 kOPJatC/oNqoHPvKAQ4aHBzcvxQV/vD9qTS7WvgwwvuvOfQ0nJZBw3qVkCOMygQRwRe0v
	 4g5iLJUv8VLwBAuObnrOVAn9IxEPXE7Hg+A3Aa9IlpJd5l23DiDiR8H6p9ovtJldzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fch6htb6PV1QNQhwpIjUQovtpP4nqGSj9YW59cqsTx4=;
	b=YVVL6umfnuzjIvHEVXcOQfzuwB2DWbIT0Dr2IuDibLGGM7dybUyKRXBqLN4m96H7ekN9
	 sA3zfL28LMnuzfDcXJxbqs7yMNtmEAAdhlwqwbQu094c07SKfIWEKxktDf47O4VFH7Soe
	 t3okLh1Oii8LZrUis17uu5J3M9Q1liqrlvVyGJpFka5imHeL7LGdCPmfu5pHLYcRwG6oV
	 kifuNzQdKyh/p+G9mRvV7xyNQl2jAuz4U/wBMDaLWqJFSXsbONRigjWuYY5k4r1iwx0AB
	 L1H2FCcK4Wbn0cLYyt+DD0Fp+q6J2zxilcLyYYdH9Y7N8RpahoNQjV1NqZWPiA+wbtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWGA+MbP;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B83E606A32C
	for <ntb@lists.linux.dev>; Fri, 18 Dec 2026 04:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B83E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yWGA+MbP
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d60183f9so1394589c88.1
        for <ntb@lists.linux.dev>; Thu, 17 Dec 2026 20:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566808; x=1798171608; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fch6htb6PV1QNQhwpIjUQovtpP4nqGSj9YW59cqsTx4=;
        b=yWGA+MbPoIRoJtnG5c9hkyiqs5TBxvxsYUmaxzRsyaI6TQ+xmXDjv1eGw4p7Az4/9m
         PkujCyasN5MLwBJuJTekqTIdZYgBVoXzG/HaQ04bJSvCC9GF3D/3wfPN5wOzeQI7suLg
         2atHakMTMmurfZe7Z1yC7uNkhDLOO184GhGzVa5FDw3JgcKJ8g6CGy8XAb/1HaC2zJhp
         5jOz/ooaCKLvtSH2kGQ2MgaP2R05S2T/TxFDVDDPlTGeIz6PfMZHq1/baN1c79l4VOyB
         5hn3jwEbMtnCjVCIpjrwIUbPrmotp85Q3OqO+UCnqT4GTF7zdAQKA3M6LjNw7GclJK5P
         hNIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566808; x=1798171608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fch6htb6PV1QNQhwpIjUQovtpP4nqGSj9YW59cqsTx4=;
        b=pEd/N8QHW7fyf65Ku73Rbhg0KIDqokkiejjNpgFgpeSr4+SeyKGw57qPn4NqcoqKEi
         A0Ys+FEogH/AS4QYOmUy5f9AOb6gr6wDhtn+MvozMT2ddLT/8RzGwfyaL942WaOLnyBB
         SrsGcJ5k6ePrY02xgdGfEA/5ebucDbMoS2D+GhL03JBbQEnsmcdd8NVdJNsR2n3lkYm3
         zR/R10QVjDXuw6GnZPKy8II6u1cee4Few9LTomKyfRhCQ2Da12kLPeNBowh90MGH5hE9
         536XpQADvf7YLqUROCYgHyMOjWzjiGOpHagSMPu3Ee9bkUsbH1EPCAUZpDqcNqo29QAE
         g4Mw==
X-Gm-Message-State: AB4q+uEz6HqqOQjt1Oo+NoMbGVUdUgNNfOKeNZ2iY4d8BtdpvIw+t+Xu
	Nbh9/ZL+znOMC01yAw84O5rN2yw9tdSAUF8RAKJ+EpC+0LElutyf+2qh
X-Gm-Gg: AZFdTZfC6bK9Rm2hziBfowvu3IlNIFT09hHy6z5hpJE3JrQds81AjKVWg/3M+jTNzkL
	qcD+sXcvr6GAudWB6x9B6RtV7bea2qCgnB/8+pEY79LBiZzHINBj3vIy1dTgW5+FI4dPXrAnLC5
	hKo7cTaPbPAKWsrLWarll5iZa3U7kUROToXupEMIVKii6x+vaUajbRyiQT2ez1TEYENQVULgPw9
	XfuqiAt2gtIE2tmP8XTNvXZxoNEk8EzdmJJzW5o3x6aPqB3U9/LZY22S0lYjAbflT1nV5cDnV2Z
	Vd6j54k4B1cXGCCOZdAT5LzpmiaJlHkJhaZp1ZgwmeTAPjxV6RajH+gOauaBf8P/monA+WvYolL
	N7JrmmnM8gUmhFb1bs5J6I5iGLZtzeTmQAock0IC4RW8iapcEeUIvsA2XtCnP0Jqpu3u2i6WAMn
	GeXbsp1sCbFu2geWPlBhluFU2JHJ1wjsRTV+77ZWK4GzYk1uzQ4khiKckNVIvzDReIFeBxYSs0V
	tPOSDG4guyu7O7d1ArPpIlF6pGa0Vj4HbP1lEvBS2sloahJlcFhlxwjk1knueUL3ZbY1RaKCyZb
	xw8fc2v5msC2d9UJO1Xw6yzcnPUjMxsS+Di+/m481QIm7kNBr63XKyK+OmHhlewVmipQO0pQ4oh
	ZFlr0
X-Received: by 2002:a05:7022:b043:20b0:1b3:af3a:e78f with SMTP id a92af1059eb24-1bc09c58837mr4224153c88.27.1797566807064;
        Thu, 17 Dec 2026 20:06:47 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm22422942c88.5.2026.12.17.20.06.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:06:46 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] ntb: avoid deadlock canceling link_work under link_event_lock
Date: Fri, 18 Dec 2026 12:06:40 +0800
Message-Id: <20261218040640.7029-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ntb_transport_link_cleanup_work() acquires nt->link_event_lock and calls
ntb_transport_link_cleanup(), which invokes
cancel_delayed_work_sync(&nt->link_work) when !nt->link_is_up. Because
ntb_transport_link_work() also acquires nt->link_event_lock, waiting
synchronously for link_work while holding link_event_lock triggers a
lockdep circular dependency and can deadlock:

  WARNING: possible circular locking dependency detected
  kworker/0:2/32 is trying to acquire lock:
  ((work_completion)(&(&nt->link_work)->work)){+.+.}-{0:0}, at: __flush_work+0x21d/0x560
  but task is already holding lock:
  (&nt->link_event_lock){+.+.}-{4:4}, at: ntb_transport_link_cleanup_work+0x1b/0x30 [ntb_transport]
   -> #1 (&nt->link_event_lock){+.+.}-{4:4}:
          ntb_transport_link_work+0x46/0xa20 [ntb_transport]
   -> #0 ((work_completion)(&(&nt->link_work)->work)){+.+.}-{0:0}:
          cancel_delayed_work_sync+0x69/0x80
          ntb_transport_link_cleanup+0xf3/0x100 [ntb_transport]
          ntb_transport_link_cleanup_work+0x23/0x30 [ntb_transport]

Use non-blocking cancel_delayed_work() in ntb_transport_link_cleanup().
Teardown in ntb_transport_free() already calls cancel_delayed_work_sync()
outside nt->link_event_lock.

Fixes: 3db835dd8f9a ("ntb: Add mutex to make link_event_callback executed linearly.")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/ntb/ntb_transport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ntb/ntb_transport.c b/drivers/ntb/ntb_transport.c
index 111111111111..222222222222 100644
--- a/drivers/ntb/ntb_transport.c
+++ b/drivers/ntb/ntb_transport.c
@@ -973,7 +973,7 @@ static void ntb_transport_link_cleanup(struct ntb_transport_ctx *nt)
 		}
 
 	if (!nt->link_is_up)
-		cancel_delayed_work_sync(&nt->link_work);
+		cancel_delayed_work(&nt->link_work);
 
 	for (i = 0; i < nt->mw_count; i++)
 		ntb_free_mw(nt, i);
-- 
2.34.1

