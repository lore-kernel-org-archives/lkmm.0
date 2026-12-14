Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232352;
	b=lEBdNQ4gEzh66fdT3FthNRg7Nyp5ddIuwCoKHN/AxLtA5kgix7Oeq5naeIhCqK9CgY6M
	 vHg3Z6t3DF/1ABTRMH4uru2A8E0ric/g8ROVUvLMiL4fgBcJmiAXR8oj+pfMZ7D7PHM/l
	 ddWvhKeLSy7imQY0kVGZ4hYHUbzes+67c8Io4HWSBFAMXjv0te+eFxXK3CaMLOwJAob9l
	 XNZH0qup1I/LnIMXDEr3oUjhSs28QQWDU8tOflUmEivCrxsKLTHg28N4ynaqvfW1G+oFG
	 juB9OPEFdTMcvnZfD2wb46oXyDoEU0KtRvOsxXqg8jg/48K9oDyleRFD1lZqcp5Jrwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QhY7E8+gQm2aD6vnhAdsC/xFU+dJeLiKWSs6pFYuct4=;
	b=Xh8SR9NPV/FqrdiOIYnHX42cx5P+urMiujCEn/RErFSoI/L4BI3yRDpdt2P7mDPp2voI
	 azZBhdEB3cbGeIAJXwMbS+9fl+VNZ6WbwVIzoTlxgo71jiGanhYAomQmrWILmYBPOlL6/
	 W9myeE3+vuIbB5O9C2VjpEFl4irc7kJidoWDNLVlG3uvQxEM2LJSc0Hq0/9AtTQK4oaY0
	 5ikT090YqjM4LUmgR3N67iK23KwkqdiHf4Q1prn8bvsBO31BtufT+68WX1GtYcI7hyDA6
	 5QR5jEVJtI5u2JMgsDpOVOLxr1uj6nfU+1lgbhisLFwi+tjUzHWi4BFXO5GLo5Lc0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wayneyan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c+edYw9Y;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3675606A329
	for <lkmm@lists.linux.dev>; Mon, 14 Dec 2026 07:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3675606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wayneyan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c+edYw9Y
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so3935679a12.2
        for <lkmm@lists.linux.dev>; Sun, 13 Dec 2026 23:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797232351; x=1797837151; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhY7E8+gQm2aD6vnhAdsC/xFU+dJeLiKWSs6pFYuct4=;
        b=c+edYw9YwL6Xv/BssFNuITx7NGpKQ4a3RchGMzlLMMXysTz8rUtkWaQ5JgPSBjZo/g
         60iNMfIARyDf6NYIpiOcF19Td83rmTKSpBelQxiPz3aoxehVurxgYgUjsHeRQewHgVlp
         0KfXDytcdhMe2OJSQkbQoMspFNypfgadm97W8Zar7pS+/qdskPsOZz7V3qXSyFDma6zS
         6ZEV1y0lv6WCkY6I1jVsBlIj7aKEEH3z0k0DNAunufjk2oNebbzfoXCFxw6glpXKfEwZ
         gEl9SwHTaijnpse21u698anFObh1sIsqiPBV27DMVRUKhu8x9MOEd6+WqJVzb02ZE/0C
         UUZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232351; x=1797837151;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhY7E8+gQm2aD6vnhAdsC/xFU+dJeLiKWSs6pFYuct4=;
        b=jZWjBKts6BI8KNQw7pl5AX9IPMQru4dJfV+SSsdB+mWXShPciZoweQosEDuNKC3tz4
         MpAXQtv3t5TTzBMtqM7biWsvfYeGKmZttz64lm46H7bdMfCpxc+h1EgIVv+6vPDiQrf/
         A+KD7iaGm1uh05PnovkcRrVtLd3i7CzNLE7Std04n9sarrBpxb+gm/N5bodAt/siDRRu
         m2tvEMkZ/70RPRDbmzAQ7HxGGYcpgTp4FzD1Wz9RQ4KoTal0L7vnzV4jMIRv0hAVkeT7
         o3r+1ItomtRr3UdNvBc/BZPF+n9jbJtcOJVGXfpAkVxCjv8Kid8jdgxOC+kbQJJvqK2p
         zwMw==
X-Forwarded-Encrypted: i=1; AL+hErHAd/NyvxBfnWhvyhkx6bjbFZ6Fj0NminJ6y+wsWy2+wOJObEGngx8WxathZBZb4NZdasGB@lists.linux.dev
X-Gm-Message-State: APuU4Z8X06bDSrWamHwNB7wIr79hukxZjD91qCPym++qkoNkbp6JnlIn
	rxwyzcoXh3Q4eq69QS4l91+/dFSk2TvIYDC8+mCy5D3JxTw9DjrJ6yKmJnD4oAM01BGTvLLDDf/
	ZuUkeyWjmAPyWuw==
X-Received: from pgby5-n2.prod.google.com ([2002:a05:6a02:6505:20b0:ce1:6563:5881])
 (user=wayneyan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr5317290637.12.1797232350816;
 Sun, 13 Dec 2026 23:12:30 -0800 (PST)
Date: Mon, 14 Dec 2026 15:12:28 +0800
X-Mailing-List: lkmm@lists.linux.dev
List-Id: <lkmm.lists.linux.dev>
List-Post: <mailto:lkmm@lists.linux.dev>
List-Help: <mailto:lkmm+help@lists.linux.dev>
List-Subscribe: <mailto:lkmm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lkmm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:lkmm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214071228.2916330-1-wayneyan@google.com>
Subject: [RFC] Interest in an MMIO extension for LKMM?
From: Wayne Yan <wayneyan@google.com>
To: Alan Stern <stern@rowland.harvard.edu>, Andrea Parri <parri.andrea@gmail.com>, 
	Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Boqun Feng <boqun.feng@gmail.com>, Nicholas Piggin <npiggin@gmail.com>, 
	David Howells <dhowells@redhat.com>, Jade Alglave <j.alglave@ucl.ac.uk>, 
	Luc Maranget <luc.maranget@inria.fr>, "Paul E . McKenney" <paulmck@kernel.org>
Cc: Akira Yokosawa <akiyks@gmail.com>, Daniel Lustig <dlustig@nvidia.com>, 
	Joel Fernandes <joelagnelf@nvidia.com>, lkmm@lists.linux.dev, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mars Cheng <marscheng@google.com>, 
	Kuan-Wei Chiu <visitorckw@google.com>, Wayne Yan <wayneyan@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

We have been prototyping an MMIO extension for LKMM covering the
portable CPU-side ordering guarantees for readX()/writeX(), relaxed
variants, and IO barriers documented in
Documentation/memory-barriers.txt and
Documentation/driver-api/device-io.rst.

Following Alan's suggestion from an earlier thread, the MMIO rules
live in a separate mmio.cat / mmio.bell included at the start of
linux-kernel.cat. However, we still have to modify the original model
to scope SMP barriers and RCU to RAM operations, as well as to
incorporate the additional ordering guarantees into hb and
propagation.

The main simplification currently is that all MMIO locations in a
litmus test are treated as belonging to a single peripheral.

Before preparing an RFC patch series, we wanted to check:

1. Would LKMM be interested in incorporating an extension like this?
2. If so, are there specific criteria or prerequisites you would want
   to see met?

Thanks,
Wayne
