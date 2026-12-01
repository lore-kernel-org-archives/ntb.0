Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141832;
	b=kW/2KoQI54/5obzCH+Cqbrb/gMOCtqzzzoCxiEvAzu+TeWPchJbzcnKqacw8xHNvMrTt
	 d7bSyOI6EPA4Vw0ETFdIP+52EvGYXawopOzJS1Rf9ANB6wBYsXymbXnz/NBD0KnSfEtuz
	 ZcuwxCFqHldYbioyjqICjfRQFa9qDhzi/2i8IgDIxhloZeyLCqYmcDIe12ZukmLMRe0/d
	 3Zkd0q4Aa/eC8wSqtHGpDFGIlm99GHCvntz8oje9sktrpmu2QSIjC33X/UHsPSL62/2Iu
	 IQKt+jHSqNiwnyfhbVO7u7kfqxfDhK13wIfQUFS3HVkR8GY+vAt2QoHBfYK79M4tTmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Riyxnq/j95EFIBYX7Z8A3ptRsZgw9tCBmzs9In3jyX4=;
	b=PIqsEd9rYZu59w+EOrpRPM4FvOxgkMlzlpvumlFFi6uv1icdHs9++dnMIQN6g9qAzB5k
	 OHTDHMYOtmTTNY/wIBqM98XzGTm+zZ3oxEa7FQ1Gh3u0dFpjd3bhLQoEcAZu58Ck5zYjL
	 4/E9XYVWxU2PyuVS3NouVbwi7Tx8RMFJvJ00RQ0lD5XJ7IjRb/am4Nn34gOZMyjMfy2cM
	 CEoFDcMVYgyNsPnEZY3U13O+AHBNgN1Kfb5opsyLjDL57LZo6VJiTSlJ3xh5WB4INy2j6
	 h6M1L38sbOKP/UWLdPhA7pPNetGW/hV2O0U1q658z3oBzFJIRiwMnwJzzQ64Ij+ryvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/l9yuxe";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED777606A320
	for <ntb@lists.linux.dev>; Tue,  1 Dec 2026 16:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED777606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/l9yuxe
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb61185057so75913505e9.1
        for <ntb@lists.linux.dev>; Tue, 01 Dec 2026 08:17:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141830; x=1796746630; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Riyxnq/j95EFIBYX7Z8A3ptRsZgw9tCBmzs9In3jyX4=;
        b=s/l9yuxeFwcy5jUUVzOEPBXL5M2OEfnN3XWgoG2J27hS77FMu69zreCBpmWuBGlt3E
         tB4t9YSzAmcEL1alVKzrDcktCDv25MMsS1ctVUhXp5by01x2nFS53rwU6arLKI1saj85
         LROe3U4TT4MAy9sopPn1B9nJjMxgphxI3uFYCAinC3twlPIcOYGWGgMjJpyKQCNRsK92
         TrTRJdq+/g22AB2lOxmWNaHsLlrHDlY1w/5z9Dx678ZFQsKD49ldkbf3VcKkxOj1H+t3
         2XsAPkuFRtXhkpAa/y/K5rq0t0Oq+L7AVpkTd6o49AJ10lcDGOQRmFH+q3HJOoDEvYAY
         rdQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141830; x=1796746630;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Riyxnq/j95EFIBYX7Z8A3ptRsZgw9tCBmzs9In3jyX4=;
        b=zadbGyRkLG8xVUz6Ifx9F8WVtiGwPkbCIkGhy53NzQuhnPA2nUoVwycZW0VKbPZ9+I
         JJIru7D+sBK6Ek8mGV6GjPW63IkMVmbF1xRFCW5o6wRYy0riQeO1yfiaYbRFAQ/X09c6
         RBGpfustgM4P1tA+jgzlNBCChUyoJ35hiZBFW0Ks+lqagmVxowk29yAdym2MqAt0FrIL
         JRxzZV9xEJYPPkE6VUHKR1EZwz3bDHEZnYDEHjcuN4KXsTJIjdznS14NUkZw/6HN83QU
         GNf/pQKkaLV0z3yqKdta1bzlfsKdrKlcvW6WcUIcoHFPz6p1iirhz0AztZ0/lX1nANg6
         mweg==
X-Forwarded-Encrypted: i=1; AL+hErGhSy7m213jre+4L6xHRFsuUeXNDzbYEMnT305Ad+u4srk5k7hXRISqg1xMK5M8s4+JVI4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/sg8COyfqaTb+X5F8jQy+JYsVw9OOx70m3QakqS9PA8AJGEFU9
	jUPNYGLjZiieN8rTP5eNxxcyCc2WvD1HU9SswuVW+y2HN7+Ojx6hYdoc
X-Gm-Gg: AZFdTZfzJOidKpVr8mPEcWdGvy4dIm2AbLaLm2AF3I+5wH7UNrLr/RJIGRTW/Q3bUMV
	MsfIQvGDxbzMTxo0UWouSbslwU6degzbaVJCCS3jnE7eLtAMBQ3kuYh2vJzkrdrJYseRD8bKtDo
	yN+xWHyRONJTsfk3QTFf4TLDU5XxO8uXn3ilOyvaG1ZDg91g73uKl1JrKQYY8XKhjS9+oY14naq
	Ekunn342XNHfbSHZFtn7vlmkcABj4UDYm8+a+4y/ZsvKCzMfcdhAlYPC3OE/se4VThTfTCIIlLU
	TATq6QDgwe4kVeI4koxxdU5zeU3p3pT4TknCB3Bd0M3ymxpRy7Sl4KnFcK24/uT4FQryRFxqB4G
	M8QPOfIVzedBaAMQXx8QcKSNhT9PRYQ2dHTbP6AkRtvi/ebkB1wwFf4+Ldw3Ah6JWurW7r4Lbxu
	o3fl6pbDk7in6sFQJUfuJqqOrmuIXuawnOuAWEp828KurqTSIVCZECPsAqS8gypr+22zsoyVeuj
	pt4ZipuwCaxNgka7WBN3J+Ik6G8sEp3DygRl/SYMTaeGZsqPQAmgU8i5oqohwOwU0kJ0X0Arf+N
	tQNpbTPr+SmY6Qh8moIaITfHgVRV21dMEpixV20UDLHVmGt34+ekOwiMrzF3cEmnVxY54cOy0tm
	+26mfkLnpXEqzn/PBAV+DigMGw+8z20Jjy3mVJsk/aV7SGeO5CS0Wqz/bbGmqRwjW/IY4CYV3Rh
	/0UXYsni+zZBp0
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr823087145e9.18.1796141830069;
        Tue, 01 Dec 2026 08:17:10 -0800 (PST)
Received: from localhost.localdomain ([31.223.101.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb905f1489sm705182455e9.0.2026.12.01.08.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:17:09 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Jon Mason <jdmason@kudzu.us>,
	Dave Jiang <dave.jiang@intel.com>,
	Allen Hubbe <allenbh@gmail.com>
Cc: Koichiro Den <den@valinux.co.jp>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>,
	stable@vger.kernel.org,
	yangqixiao <yangqixiao@inspur.com>
Subject: [PATCH v3] ntb: ntb_tool: accept hexadecimal addresses in peer_mw_trans again
Date: Tue,  1 Dec 2026 19:16:58 +0300
Message-Id: <20261201161658.6286-1-kaynak.oguzhan0@gmail.com>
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

Commit 21fbdc4d0b1e ("ntb/ntb_tool: correct sscanf format for u64 and
size_t in tool_peer_mw_trans_write") changed the format of the
peer_mw_trans parser from "%lli:%zi" to "%llu:%zu". Unlike %lli, the
kernel's vsscanf() parses %llu in base 10 only, so an address written in
hexadecimal is read as 0, the ':' in the format no longer matches, and
the write fails with -EINVAL.

This breaks the usage documented at the top of ntb_tool.c
("echo 0xADD0BA5E:16384 > $DBG_DIR/peer0/peer_mw_trans0") and the NTB
selftest. tools/testing/selftests/ntb/ntb_test.sh writes back the "DMA
Address" that mw_trans<N> prints with %pad, i.e. in hexadecimal. As the
address format comes from ntb_tool itself, the first memory window test
fails this way independent of the NTB hardware driver:

  Running mw0 tests on: 0000:00:04.0 /  0000:00:05.0
  ntb_test.sh: line 117: echo: write error: Invalid argument

Split the input at the ':' and parse both fields with kstrtou64() and
kstrtoul() in base 0. Both fields again take decimal, 0x-prefixed
hexadecimal and 0-prefixed octal, as they did with "%lli:%zi" before
that commit and as every other number ntb_tool reads does (kstrto*()
with base 0, or %lli). Unlike with "%lli:%zi", a negative value,
whitespace around a number and anything after a number (except the
newline from echo) are rejected; a malformed size no longer reads as 0
and unmaps the window. Document the rule next to the usage example.

Found by running the NTB selftest against a virtual NTB device in
QEMU; the fix was tested the same way: the unmodified selftest passes,
hexadecimal addresses and sizes are accepted ("0x1000:0x1000" maps 4096
bytes), and "-1:16384", "0x1000:-1", "0x1000:16384x", "0x1000:",
"0x1000" and ":16384" are rejected.

I directed an AI coding assistant (an LLM), which analysed the
regression, drafted the fix and this changelog, and wrote and ran the
QEMU tests; I reviewed and tested the result.

Fixes: 21fbdc4d0b1e ("ntb/ntb_tool: correct sscanf format for u64 and size_t in tool_peer_mw_trans_write")
Cc: stable@vger.kernel.org
Cc: yangqixiao <yangqixiao@inspur.com>
Suggested-by: Koichiro Den <den@valinux.co.jp>
Signed-off-by: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
---

Notes:
    v3:
    - Parse the size with kstrtoul(base 0) as well, so "0x1000:0x1000" maps
      0x1000 bytes instead of reading the size as 0 and unmapping, and
      anything after the size is rejected (Koichiro Den).
    - Both fields now use base 0, as before 21fbdc4d0b1e and as the rest of
      ntb_tool; document that in the usage comment (Koichiro Den, Dave Jiang).
    - Describe the AI assistance in the changelog instead of the tag used
      in v1 and v2, following Documentation/process/generated-content.rst.
    
    v2:
    - Keep rejecting a negative address: split at ':' with strsep() and
      parse the address with kstrtou64(base 0) instead of going back to
      %lli (Koichiro Den).
    
    v2: https://lore.kernel.org/all/20261127154157.3541-1-kaynak.oguzhan0@gmail.com/
    v1: https://lore.kernel.org/all/20261126031506.165973-1-kaynak.oguzhan0@gmail.com/

 drivers/ntb/test/ntb_tool.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/ntb/test/ntb_tool.c b/drivers/ntb/test/ntb_tool.c
index 7a88014..7a0f497 100644
--- a/drivers/ntb/test/ntb_tool.c
+++ b/drivers/ntb/test/ntb_tool.c
@@ -168,6 +168,8 @@
  * root@peer# head -c 7 $DBG_DIR/peer0/mw0
  *
  * # Map outbound memory window/check it settings (on peer device)
+ * # (address:size; like the other numbers here, each may be decimal,
+ * # 0x-prefixed hexadecimal or 0-prefixed octal; a size of 0 unmaps)
  * root@peer# echo 0xADD0BA5E:16384 > $DBG_DIR/peer0/peer_mw_trans0
  * root@peer# cat $DBG_DIR/peer0/peer_mw_trans0
  *
@@ -926,8 +928,10 @@ static ssize_t tool_peer_mw_trans_write(struct file *filep,
 	struct tool_mw *outmw = outmw_wrap->mw;
 	size_t buf_size, wsize;
 	char buf[TOOL_BUF_LEN];
-	int ret, n;
+	char *addr_str, *size_str;
+	unsigned long val;
 	u64 addr;
+	int ret;
 
 	buf_size = min(size, (sizeof(buf) - 1));
 	if (copy_from_user(buf, ubuf, buf_size))
@@ -935,10 +939,20 @@ static ssize_t tool_peer_mw_trans_write(struct file *filep,
 
 	buf[buf_size] = '\0';
 
-	n = sscanf(buf, "%llu:%zu", &addr, &wsize);
-	if (n != 2)
+	size_str = buf;
+	addr_str = strsep(&size_str, ":");
+	if (!size_str)
 		return -EINVAL;
 
+	ret = kstrtou64(addr_str, 0, &addr);
+	if (ret)
+		return ret;
+
+	ret = kstrtoul(size_str, 0, &val);
+	if (ret)
+		return ret;
+	wsize = val;
+
 	tool_free_peer_mw(outmw->tc, outmw->widx);
 	if (wsize) {
 		ret = tool_setup_peer_mw(outmw->tc, outmw_wrap->pidx,
-- 
2.34.1

